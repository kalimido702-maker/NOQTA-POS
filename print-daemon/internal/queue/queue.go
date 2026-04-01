// Package queue implements a persistent, per-printer job queue with
// retry/backoff and graceful drain on shutdown.
package queue

import (
	"context"
	"encoding/base64"
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"sync"
	"time"

	"github.com/google/uuid"
	"github.com/masrpos/print-daemon/internal/config"
	"github.com/masrpos/print-daemon/internal/escpos"
	"github.com/masrpos/print-daemon/internal/logger"
	"github.com/masrpos/print-daemon/internal/printer"
)

// ─── Job types ───────────────────────────────────────────────────────────────

type JobType string

const (
	JobTypeReceipt JobType = "receipt"
	JobTypeLabel   JobType = "label"
	JobTypeRaw     JobType = "raw"
)

type JobStatus string

const (
	StatusPending    JobStatus = "pending"
	StatusProcessing JobStatus = "processing"
	StatusDone       JobStatus = "done"
	StatusFailed     JobStatus = "failed"
	StatusCancelled  JobStatus = "cancelled"
)

type ReceiptItem struct {
	Name      string  `json:"name"`
	Qty       int     `json:"qty"`
	UnitPrice float64 `json:"unitPrice"`
	Total     float64 `json:"total"`
}

type ReceiptData struct {
	StoreName     string        `json:"storeName"`
	StoreAddress  string        `json:"storeAddress,omitempty"`
	StorePhone    string        `json:"storePhone,omitempty"`
	InvoiceNumber string        `json:"invoiceNumber"`
	Date          string        `json:"date"`
	Cashier       string        `json:"cashier,omitempty"`
	TableNumber   string        `json:"tableNumber,omitempty"`
	CustomerName  string        `json:"customerName,omitempty"`
	Items         []ReceiptItem `json:"items"`
	Subtotal      float64       `json:"subtotal"`
	Discount      float64       `json:"discount,omitempty"`
	Tax           float64       `json:"tax,omitempty"`
	Total         float64       `json:"total"`
	PaidAmount    float64       `json:"paidAmount,omitempty"`
	Change        float64       `json:"change,omitempty"`
	PaymentMethod string        `json:"paymentMethod,omitempty"`
	FooterText    string        `json:"footerText,omitempty"`
	Currency      string        `json:"currency,omitempty"`
	OpenDrawer    bool          `json:"openDrawer,omitempty"`
	QRData        string        `json:"qrData,omitempty"`
}

type LabelData struct {
	ProductName string  `json:"productName"`
	Barcode     string  `json:"barcode"`
	Price       float64 `json:"price,omitempty"`
	Currency    string  `json:"currency,omitempty"`
	Copies      int     `json:"copies,omitempty"`
}

type Job struct {
	ID          string      `json:"id"`
	PrinterID   string      `json:"printerId"`
	Type        JobType     `json:"type"`
	ReceiptData *ReceiptData `json:"receiptData,omitempty"`
	LabelData   []LabelData `json:"labelData,omitempty"`
	// Base64-encoded raw ESC/POS bytes
	RawBytes    string    `json:"rawBytes,omitempty"`
	Copies      int       `json:"copies"`
	Priority    int       `json:"priority"`
	Status      JobStatus `json:"status"`
	CreatedAt   int64     `json:"createdAt"`
	StartedAt   int64     `json:"startedAt,omitempty"`
	CompletedAt int64     `json:"completedAt,omitempty"`
	Attempts    int       `json:"attempts"`
	MaxAttempts int       `json:"maxAttempts"`
	Error       string    `json:"error,omitempty"`
}

// ─── Queue ───────────────────────────────────────────────────────────────────

type Queue struct {
	mu           sync.RWMutex
	jobs         map[string]*Job
	pendingByPrinter map[string]chan struct{} // notify channel per printer
	cfg          *config.Config
	log          *logger.Logger
	retryDelayMs int
	maxRetries   int
	dataPath     string
	wg           sync.WaitGroup
}

func New(cfg *config.Config, log *logger.Logger) (*Queue, error) {
	dataPath := filepath.Join(cfg.DataDir, "jobs.json")
	q := &Queue{
		jobs:             make(map[string]*Job),
		pendingByPrinter: make(map[string]chan struct{}),
		cfg:              cfg,
		log:              log,
		retryDelayMs:     cfg.Queue.RetryDelayMs,
		maxRetries:       cfg.Queue.MaxRetries,
		dataPath:         dataPath,
	}
	if err := q.loadPersisted(); err != nil {
		log.Warn("queue", fmt.Sprintf("could not load persisted jobs: %v", err))
	}
	return q, nil
}

// Submit adds a new job to the queue and returns the job ID.
func (q *Queue) Submit(job Job) (string, error) {
	if job.PrinterID == "" {
		pcfg, ok := q.cfg.GetDefaultPrinter()
		if !ok {
			return "", fmt.Errorf("no printer specified and no default printer configured")
		}
		job.PrinterID = pcfg.ID
	}

	if _, ok := q.cfg.GetPrinter(job.PrinterID); !ok {
		return "", fmt.Errorf("printer %q not found in config", job.PrinterID)
	}

	job.ID = uuid.NewString()
	job.Status = StatusPending
	job.CreatedAt = time.Now().UnixMilli()
	job.Attempts = 0
	if job.Copies < 1 {
		job.Copies = 1
	}
	if job.MaxAttempts < 1 {
		job.MaxAttempts = q.maxRetries + 1
	}

	q.mu.Lock()
	if len(q.jobs) >= q.cfg.Queue.MaxQueueSize {
		q.mu.Unlock()
		return "", fmt.Errorf("queue is full (%d jobs)", q.cfg.Queue.MaxQueueSize)
	}
	q.jobs[job.ID] = &job
	q.mu.Unlock()

	q.persist()
	q.notifyPrinter(job.PrinterID)

	q.log.Info("queue", fmt.Sprintf("job %s submitted for printer %s (type=%s)", job.ID, job.PrinterID, job.Type))
	return job.ID, nil
}

// GetJob returns a copy of the job with the given ID.
func (q *Queue) GetJob(id string) (Job, bool) {
	q.mu.RLock()
	defer q.mu.RUnlock()
	j, ok := q.jobs[id]
	if !ok {
		return Job{}, false
	}
	return *j, true
}

// ListJobs returns up to n most-recent jobs (all statuses).
func (q *Queue) ListJobs(n int) []Job {
	q.mu.RLock()
	defer q.mu.RUnlock()
	out := make([]Job, 0, len(q.jobs))
	for _, j := range q.jobs {
		out = append(out, *j)
	}
	// Simple insertion sort by createdAt desc — queue sizes are small
	for i := 1; i < len(out); i++ {
		for k := i; k > 0 && out[k].CreatedAt > out[k-1].CreatedAt; k-- {
			out[k], out[k-1] = out[k-1], out[k]
		}
	}
	if n > 0 && len(out) > n {
		out = out[:n]
	}
	return out
}

// CancelJob marks a pending job as cancelled.
func (q *Queue) CancelJob(id string) error {
	q.mu.Lock()
	defer q.mu.Unlock()
	j, ok := q.jobs[id]
	if !ok {
		return fmt.Errorf("job %s not found", id)
	}
	if j.Status != StatusPending {
		return fmt.Errorf("job %s cannot be cancelled (status=%s)", id, j.Status)
	}
	j.Status = StatusCancelled
	q.persist()
	return nil
}

// Counts returns summary counters.
func (q *Queue) Counts() (total, pending, processing, failed int) {
	q.mu.RLock()
	defer q.mu.RUnlock()
	total = len(q.jobs)
	for _, j := range q.jobs {
		switch j.Status {
		case StatusPending:
			pending++
		case StatusProcessing:
			processing++
		case StatusFailed:
			failed++
		}
	}
	return
}

// ─── Run — main queue processor ─────────────────────────────────────────────

// Run starts per-printer worker goroutines and processes pending jobs.
// It returns when ctx is cancelled.
func (q *Queue) Run(ctx context.Context) {
	// Start a worker goroutine for each configured printer
	for _, pcfg := range q.cfg.ListPrinters() {
		if !pcfg.Enabled {
			continue
		}
		q.ensureWorker(ctx, pcfg)
	}

	// Watch for new printers while running (config hot-reload not needed for now;
	// re-check pending queue every 30 seconds to catch missed notify signals)
	ticker := time.NewTicker(30 * time.Second)
	defer ticker.Stop()

	for {
		select {
		case <-ctx.Done():
			return
		case <-ticker.C:
			// Re-notify all printers in case a signal was missed
			for _, pcfg := range q.cfg.ListPrinters() {
				if pcfg.Enabled {
					q.ensureWorker(ctx, pcfg)
					q.notifyPrinter(pcfg.ID)
				}
			}
		}
	}
}

func (q *Queue) ensureWorker(ctx context.Context, pcfg config.PrinterConfig) {
	q.mu.Lock()
	if _, exists := q.pendingByPrinter[pcfg.ID]; !exists {
		ch := make(chan struct{}, 1)
		q.pendingByPrinter[pcfg.ID] = ch
		q.wg.Add(1)
		go q.printerWorker(ctx, pcfg, ch)
	}
	q.mu.Unlock()
}

func (q *Queue) notifyPrinter(printerID string) {
	q.mu.RLock()
	ch, ok := q.pendingByPrinter[printerID]
	q.mu.RUnlock()
	if ok {
		select {
		case ch <- struct{}{}:
		default: // already notified; don't block
		}
	}
}

// printerWorker processes jobs for a single printer sequentially.
func (q *Queue) printerWorker(ctx context.Context, pcfg config.PrinterConfig, notify <-chan struct{}) {
	defer q.wg.Done()
	log := q.log

	p, err := printer.New(pcfg, log)
	if err != nil {
		log.Error("queue/worker", fmt.Sprintf("failed to create printer %q: %v — worker exiting", pcfg.Name, err))
		return
	}

	log.Info("queue/worker", fmt.Sprintf("worker started for printer %q (%s)", pcfg.Name, pcfg.ConnectionType))

	for {
		select {
		case <-ctx.Done():
			log.Info("queue/worker", fmt.Sprintf("worker for %q stopping", pcfg.Name))
			return
		case <-notify:
			q.drainPrinterQueue(ctx, pcfg.ID, p)
		}
	}
}

// drainPrinterQueue processes all pending jobs for the given printer.
func (q *Queue) drainPrinterQueue(ctx context.Context, printerID string, p printer.Printer) {
	for {
		job := q.nextPending(printerID)
		if job == nil {
			return
		}
		select {
		case <-ctx.Done():
			return
		default:
		}
		q.processJob(job, p)
	}
}

func (q *Queue) nextPending(printerID string) *Job {
	q.mu.Lock()
	defer q.mu.Unlock()
	for _, j := range q.jobs {
		if j.PrinterID == printerID && j.Status == StatusPending {
			return j
		}
	}
	return nil
}

func (q *Queue) processJob(job *Job, p printer.Printer) {
	q.mu.Lock()
	job.Status = StatusProcessing
	job.StartedAt = time.Now().UnixMilli()
	job.Attempts++
	q.mu.Unlock()
	q.persist()

	q.log.Info("queue/worker", fmt.Sprintf("printing job %s (attempt %d/%d)", job.ID, job.Attempts, job.MaxAttempts))

	data, err := q.buildBytes(job, p)
	if err != nil {
		q.failOrRetry(job, fmt.Errorf("build ESC/POS bytes: %w", err))
		return
	}

	printErr := p.Print(data)

	q.mu.Lock()
	defer q.mu.Unlock()

	if printErr != nil {
		q.log.Warn("queue/worker", fmt.Sprintf("job %s failed: %v", job.ID, printErr))
		if job.Attempts < job.MaxAttempts {
			delay := time.Duration(q.retryDelayMs) * time.Millisecond * (1 << uint(job.Attempts-1))
			job.Status = StatusPending
			job.Error = printErr.Error()
			q.persist()
			// Re-notify after backoff delay (non-blocking)
			printerID := job.PrinterID
			go func() {
				time.Sleep(delay)
				q.notifyPrinter(printerID)
			}()
		} else {
			job.Status = StatusFailed
			job.Error = printErr.Error()
			job.CompletedAt = time.Now().UnixMilli()
			q.persist()
		}
		return
	}

	job.Status = StatusDone
	job.CompletedAt = time.Now().UnixMilli()
	job.Error = ""
	q.persist()
	q.log.Info("queue/worker", fmt.Sprintf("job %s done", job.ID))
}

func (q *Queue) failOrRetry(job *Job, err error) {
	q.mu.Lock()
	defer q.mu.Unlock()
	job.Status = StatusFailed
	job.Error = err.Error()
	job.CompletedAt = time.Now().UnixMilli()
	q.persist()
}

// ─── ESC/POS byte builder ────────────────────────────────────────────────────

func (q *Queue) buildBytes(job *Job, p printer.Printer) ([]byte, error) {
	pcfg, ok := q.cfg.GetPrinter(job.PrinterID)
	if !ok {
		return nil, fmt.Errorf("printer %s not found", job.PrinterID)
	}

	cols := escpos.Cols80mm
	if pcfg.PaperWidth == "58mm" {
		cols = escpos.Cols58mm
	}
	enc := pcfg.CharEncoding
	if enc == "" {
		enc = "utf8"
	}

	switch job.Type {
	case JobTypeRaw:
		if job.RawBytes == "" {
			return nil, fmt.Errorf("rawBytes is empty")
		}
		data, err := base64.StdEncoding.DecodeString(job.RawBytes)
		if err != nil {
			return nil, fmt.Errorf("decode rawBytes: %w", err)
		}
		return data, nil

	case JobTypeReceipt:
		if job.ReceiptData == nil {
			return nil, fmt.Errorf("receiptData is nil")
		}
		return buildReceipt(job.ReceiptData, cols, enc), nil

	case JobTypeLabel:
		if len(job.LabelData) == 0 {
			return nil, fmt.Errorf("labelData is empty")
		}
		return buildLabels(job.LabelData, cols, enc), nil

	default:
		return nil, fmt.Errorf("unknown job type: %q", job.Type)
	}
}

// ─── Receipt renderer ────────────────────────────────────────────────────────

func buildReceipt(d *ReceiptData, cols int, enc string) []byte {
	cur := d.Currency
	if cur == "" {
		cur = "EGP"
	}

	b := escpos.New(cols, enc)

	// Header
	b.AlignCenter().DoubleHeight().Bold(d.StoreName).NormalSize()
	if d.StoreAddress != "" {
		b.AlignCenter().Text(d.StoreAddress)
	}
	if d.StorePhone != "" {
		b.AlignCenter().Text(d.StorePhone)
	}
	b.Divider()

	// Invoice info
	b.AlignLeft()
	b.TwoCol("رقم الفاتورة:", d.InvoiceNumber)
	b.TwoCol("التاريخ:", d.Date)
	if d.Cashier != "" {
		b.TwoCol("الكاشير:", d.Cashier)
	}
	if d.TableNumber != "" {
		b.TwoCol("الطاولة:", d.TableNumber)
	}
	if d.CustomerName != "" {
		b.TwoCol("العميل:", d.CustomerName)
	}
	b.Divider()

	// Items
	for _, item := range d.Items {
		b.ItemRow(item.Name, item.Qty, item.UnitPrice, item.Total, cur+" ")
	}
	b.Divider()

	// Totals
	b.TwoCol("الإجمالي الفرعي:", fmt.Sprintf("%.2f %s", d.Subtotal, cur))
	if d.Discount > 0 {
		b.TwoCol("الخصم:", fmt.Sprintf("-%.2f %s", d.Discount, cur))
	}
	if d.Tax > 0 {
		b.TwoCol("الضريبة:", fmt.Sprintf("%.2f %s", d.Tax, cur))
	}
	b.BoldTotal(fmt.Sprintf("الإجمالي: %.2f %s", d.Total, cur), cols)
	if d.PaymentMethod != "" {
		b.TwoCol("طريقة الدفع:", d.PaymentMethod)
	}
	if d.PaidAmount > 0 {
		b.TwoCol("المدفوع:", fmt.Sprintf("%.2f %s", d.PaidAmount, cur))
	}
	if d.Change > 0 {
		b.TwoCol("الباقي:", fmt.Sprintf("%.2f %s", d.Change, cur))
	}
	b.Divider()

	// QR code
	if d.QRData != "" {
		b.QRCode(d.QRData, 4)
	}

	// Footer
	footer := d.FooterText
	if footer == "" {
		footer = "شكراً لتعاملكم معنا"
	}
	b.AlignCenter().Text(footer)

	// Cash drawer
	if d.OpenDrawer {
		b.OpenDrawer()
	}

	b.Feed(4).Cut()
	return b.Bytes()
}

// ─── Label renderer ──────────────────────────────────────────────────────────

func buildLabels(labels []LabelData, cols int, enc string) []byte {
	b := escpos.New(cols, enc)
	for _, lbl := range labels {
		copies := lbl.Copies
		if copies < 1 {
			copies = 1
		}
		for i := 0; i < copies; i++ {
			b.AlignCenter().Text(lbl.ProductName)
			b.Barcode(lbl.Barcode)
			if lbl.Price > 0 {
				cur := lbl.Currency
				if cur == "" {
					cur = "EGP"
				}
				b.AlignCenter().Text(fmt.Sprintf("%.2f %s", lbl.Price, cur))
			}
			b.Feed(2).Cut()
		}
	}
	return b.Bytes()
}

// ─── Persistence ─────────────────────────────────────────────────────────────

func (q *Queue) persist() {
	q.mu.RLock()
	snapshot := make(map[string]*Job, len(q.jobs))
	for k, v := range q.jobs {
		cp := *v
		snapshot[k] = &cp
	}
	q.mu.RUnlock()

	// Prune completed/cancelled jobs older than 24h
	cutoff := time.Now().Add(-24 * time.Hour).UnixMilli()
	for k, j := range snapshot {
		if (j.Status == StatusDone || j.Status == StatusCancelled) && j.CompletedAt > 0 && j.CompletedAt < cutoff {
			delete(snapshot, k)
		}
	}

	data, err := json.Marshal(snapshot)
	if err != nil {
		q.log.Warn("queue", fmt.Sprintf("persist marshal error: %v", err))
		return
	}
	if err := os.WriteFile(q.dataPath, data, 0644); err != nil {
		q.log.Warn("queue", fmt.Sprintf("persist write error: %v", err))
	}
}

func (q *Queue) loadPersisted() error {
	data, err := os.ReadFile(q.dataPath)
	if os.IsNotExist(err) {
		return nil
	}
	if err != nil {
		return err
	}
	var jobs map[string]*Job
	if err := json.Unmarshal(data, &jobs); err != nil {
		return err
	}
	q.mu.Lock()
	defer q.mu.Unlock()
	// Only restore pending jobs — others are stale
	for k, j := range jobs {
		if j.Status == StatusPending {
			q.jobs[k] = j
		}
	}
	q.log.Info("queue", fmt.Sprintf("restored %d pending jobs from disk", len(q.jobs)))
	return nil
}

// WaitDrain blocks until all in-progress jobs finish or ctx expires.
func (q *Queue) WaitDrain(ctx context.Context) {
	done := make(chan struct{})
	go func() {
		q.wg.Wait()
		close(done)
	}()
	select {
	case <-done:
	case <-ctx.Done():
	}
}
