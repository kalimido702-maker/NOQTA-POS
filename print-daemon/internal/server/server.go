// Package server exposes the print daemon's HTTP API.
// All endpoints are JSON over HTTP on 127.0.0.1 only — never exposed externally.
package server

import (
	"context"
	"encoding/json"
	"fmt"
	"net/http"
	"strings"
	"time"

	"github.com/masrpos/print-daemon/internal/config"
	"github.com/masrpos/print-daemon/internal/logger"
	"github.com/masrpos/print-daemon/internal/queue"
	"github.com/google/uuid"
)

// ─── API request/response types ──────────────────────────────────────────────

type apiResp struct {
	OK    bool        `json:"ok"`
	Data  interface{} `json:"data,omitempty"`
	Error string      `json:"error,omitempty"`
}

type submitJobReq struct {
	PrinterID   string            `json:"printerId"`
	Type        queue.JobType     `json:"type"`
	ReceiptData *queue.ReceiptData `json:"receiptData,omitempty"`
	LabelData   []queue.LabelData `json:"labelData,omitempty"`
	RawBytes    string            `json:"rawBytes,omitempty"`
	Copies      int               `json:"copies,omitempty"`
	Priority    int               `json:"priority,omitempty"`
}

// ─── Server ───────────────────────────────────────────────────────────────────

type Server struct {
	cfg     *config.Config
	queue   *queue.Queue
	log     *logger.Logger
	version string
	start   time.Time
	srv     *http.Server
}

func New(cfg *config.Config, q *queue.Queue, log *logger.Logger, version string) *Server {
	return &Server{
		cfg:     cfg,
		queue:   q,
		log:     log,
		version: version,
		start:   time.Now(),
	}
}

func (s *Server) Start(addr string) error {
	mux := http.NewServeMux()
	mux.HandleFunc("/health", s.handleHealth)
	mux.HandleFunc("/printers", s.handlePrinters)
	mux.HandleFunc("/printers/", s.handlePrinterByID)
	mux.HandleFunc("/jobs", s.handleJobs)
	mux.HandleFunc("/jobs/", s.handleJobByID)

	s.srv = &http.Server{
		Addr:         addr,
		Handler:      s.corsMiddleware(mux),
		ReadTimeout:  10 * time.Second,
		WriteTimeout: 30 * time.Second,
		IdleTimeout:  60 * time.Second,
	}
	s.log.Info("server", fmt.Sprintf("HTTP server listening on http://%s", addr))
	return s.srv.ListenAndServe()
}

func (s *Server) Stop(ctx context.Context) error {
	if s.srv != nil {
		return s.srv.Shutdown(ctx)
	}
	return nil
}

// corsMiddleware allows requests from Electron renderer (file:// and local devserver)
func (s *Server) corsMiddleware(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Access-Control-Allow-Origin", "*")
		w.Header().Set("Access-Control-Allow-Methods", "GET, POST, DELETE, OPTIONS")
		w.Header().Set("Access-Control-Allow-Headers", "Content-Type")
		if r.Method == http.MethodOptions {
			w.WriteHeader(http.StatusNoContent)
			return
		}
		next.ServeHTTP(w, r)
	})
}

// ─── Handlers ─────────────────────────────────────────────────────────────────

// GET /health
func (s *Server) handleHealth(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		s.writeErr(w, http.StatusMethodNotAllowed, "method not allowed")
		return
	}
	total, pending, processing, failed := s.queue.Counts()
	s.writeOK(w, map[string]interface{}{
		"running": true,
		"version": s.version,
		"uptime":  time.Since(s.start).Seconds(),
		"queue": map[string]int{
			"total":      total,
			"pending":    pending,
			"processing": processing,
			"failed":     failed,
		},
		"printers": s.cfg.ListPrinters(),
	})
}

// GET /printers        — list all printers
// POST /printers       — add/update a printer
func (s *Server) handlePrinters(w http.ResponseWriter, r *http.Request) {
	switch r.Method {
	case http.MethodGet:
		s.writeOK(w, s.cfg.ListPrinters())

	case http.MethodPost:
		var p config.PrinterConfig
		if !s.parseBody(w, r, &p) {
			return
		}
		if p.ID == "" {
			p.ID = uuid.NewString()
		}
		if err := s.cfg.UpsertPrinter(p); err != nil {
			s.writeErr(w, http.StatusInternalServerError, err.Error())
			return
		}
		s.writeOK(w, p)

	default:
		s.writeErr(w, http.StatusMethodNotAllowed, "method not allowed")
	}
}

// DELETE /printers/:id  — remove a printer
// GET    /printers/:id  — get a single printer
func (s *Server) handlePrinterByID(w http.ResponseWriter, r *http.Request) {
	id := strings.TrimPrefix(r.URL.Path, "/printers/")
	if id == "" {
		s.writeErr(w, http.StatusBadRequest, "printer id required")
		return
	}
	switch r.Method {
	case http.MethodGet:
		p, ok := s.cfg.GetPrinter(id)
		if !ok {
			s.writeErr(w, http.StatusNotFound, "printer not found")
			return
		}
		s.writeOK(w, p)

	case http.MethodDelete:
		if err := s.cfg.RemovePrinter(id); err != nil {
			s.writeErr(w, http.StatusInternalServerError, err.Error())
			return
		}
		s.writeOK(w, map[string]string{"id": id})

	default:
		s.writeErr(w, http.StatusMethodNotAllowed, "method not allowed")
	}
}

// GET  /jobs       — list recent jobs (up to 100)
// POST /jobs       — submit and WAIT for a print job to complete (blocking)
//
// The handler blocks until the job reaches status done/failed/cancelled or the
// request context is cancelled (client disconnected or server shutting down).
// This eliminates all client-side polling — one request, one response.
func (s *Server) handleJobs(w http.ResponseWriter, r *http.Request) {
	switch r.Method {
	case http.MethodGet:
		s.writeOK(w, s.queue.ListJobs(100))

	case http.MethodPost:
		var req submitJobReq
		if !s.parseBody(w, r, &req) {
			return
		}
		if req.Type == "" {
			s.writeErr(w, http.StatusBadRequest, "type is required")
			return
		}
		job := queue.Job{
			PrinterID:   req.PrinterID,
			Type:        req.Type,
			ReceiptData: req.ReceiptData,
			LabelData:   req.LabelData,
			RawBytes:    req.RawBytes,
			Copies:      req.Copies,
			Priority:    req.Priority,
		}
		jobID, err := s.queue.Submit(job)
		if err != nil {
			s.writeErr(w, http.StatusBadRequest, err.Error())
			return
		}

		// Block until the job finishes (or the client disconnects / 30s timeout)
		ctx, cancel := context.WithTimeout(r.Context(), 30*time.Second)
		defer cancel()

		result := s.queue.WaitForJob(ctx, jobID)

		if result.Status == queue.StatusDone {
			s.writeOK(w, map[string]string{"jobId": jobID, "status": string(result.Status)})
		} else {
			s.writeErr(w, http.StatusInternalServerError,
				fmt.Sprintf("print failed: %s", result.Error))
		}

	default:
		s.writeErr(w, http.StatusMethodNotAllowed, "method not allowed")
	}
}

// GET    /jobs/:id         — job status
// POST   /jobs/:id/cancel  — cancel job
func (s *Server) handleJobByID(w http.ResponseWriter, r *http.Request) {
	path := strings.TrimPrefix(r.URL.Path, "/jobs/")
	parts := strings.SplitN(path, "/", 2)
	id := parts[0]
	action := ""
	if len(parts) == 2 {
		action = parts[1]
	}

	if id == "" {
		s.writeErr(w, http.StatusBadRequest, "job id required")
		return
	}

	switch {
	case r.Method == http.MethodGet && action == "":
		job, ok := s.queue.GetJob(id)
		if !ok {
			s.writeErr(w, http.StatusNotFound, "job not found")
			return
		}
		s.writeOK(w, job)

	case r.Method == http.MethodPost && action == "cancel":
		if err := s.queue.CancelJob(id); err != nil {
			s.writeErr(w, http.StatusBadRequest, err.Error())
			return
		}
		s.writeOK(w, map[string]string{"id": id, "status": "cancelled"})

	default:
		s.writeErr(w, http.StatusMethodNotAllowed, "method not allowed")
	}
}

// ─── Helpers ─────────────────────────────────────────────────────────────────

func (s *Server) parseBody(w http.ResponseWriter, r *http.Request, v interface{}) bool {
	if r.Body == nil {
		s.writeErr(w, http.StatusBadRequest, "request body required")
		return false
	}
	dec := json.NewDecoder(r.Body)
	dec.DisallowUnknownFields()
	if err := dec.Decode(v); err != nil {
		s.writeErr(w, http.StatusBadRequest, fmt.Sprintf("invalid JSON: %v", err))
		return false
	}
	return true
}

func (s *Server) writeOK(w http.ResponseWriter, data interface{}) {
	s.writeJSON(w, http.StatusOK, apiResp{OK: true, Data: data})
}

func (s *Server) writeErr(w http.ResponseWriter, code int, msg string) {
	s.log.Warn("server", fmt.Sprintf("HTTP %d: %s", code, msg))
	s.writeJSON(w, code, apiResp{OK: false, Error: msg})
}

func (s *Server) writeJSON(w http.ResponseWriter, code int, v interface{}) {
	w.Header().Set("Content-Type", "application/json; charset=utf-8")
	w.WriteHeader(code)
	_ = json.NewEncoder(w).Encode(v)
}
