//go:build !windows

// CUPS printer backend for macOS and Linux.
// Uses the system `lpr` command with the -l (raw/passthrough) flag, which
// instructs CUPS to send the data to the printer without any filtering —
// the ESC/POS bytes arrive exactly as sent.
package printer

import (
	"bytes"
	"fmt"
	"os/exec"
	"time"

	"github.com/masrpos/print-daemon/internal/config"
	"github.com/masrpos/print-daemon/internal/logger"
)

type cupsPrinter struct {
	cfg config.PrinterConfig
	log *logger.Logger
}

func newWindows(cfg config.PrinterConfig, log *logger.Logger) (Printer, error) {
	// Windows printer type is not available on non-Windows — treat as CUPS.
	log.Warn("printer/cups", fmt.Sprintf("printer %q: connectionType=windows is not supported on this OS, falling back to cups", cfg.Name))
	return &cupsPrinter{cfg: cfg, log: log}, nil
}

func newCUPS(cfg config.PrinterConfig, log *logger.Logger) (Printer, error) {
	if cfg.SystemName == "" {
		return nil, fmt.Errorf("CUPS printer %q: systemName must be set to the CUPS queue name", cfg.Name)
	}
	return &cupsPrinter{cfg: cfg, log: log}, nil
}

func (p *cupsPrinter) Name() string { return p.cfg.Name }

func (p *cupsPrinter) Print(data []byte) error {
	queueName := p.cfg.SystemName
	if queueName == "" {
		queueName = "default"
	}

	// `lpr -P <queue> -l` — the -l flag sends the file as a raw data stream
	// bypassing all CUPS filters.
	cmd := exec.Command("lpr", "-P", queueName, "-l")
	cmd.Stdin = bytes.NewReader(data)

	var stderr bytes.Buffer
	cmd.Stderr = &stderr

	done := make(chan error, 1)
	go func() { done <- cmd.Run() }()

	timeout := time.Duration(effectiveWriteTimeoutMs(p.cfg)) * time.Millisecond
	select {
	case err := <-done:
		if err != nil {
			return fmt.Errorf("lpr -P %q: %w — stderr: %s", queueName, err, stderr.String())
		}
	case <-time.After(timeout):
		_ = cmd.Process.Kill()
		return fmt.Errorf("lpr -P %q: timed out after %v", queueName, timeout)
	}

	p.log.Debug("printer/cups", fmt.Sprintf("sent %d bytes to CUPS queue %q", len(data), queueName))
	return nil
}

func (p *cupsPrinter) Ping() error {
	// lpstat -p <queue> exits 0 if the printer is known to CUPS
	queueName := p.cfg.SystemName
	if queueName == "" {
		return nil
	}
	cmd := exec.Command("lpstat", "-p", queueName)
	if err := cmd.Run(); err != nil {
		return fmt.Errorf("lpstat -p %q: printer not found in CUPS", queueName)
	}
	return nil
}

func effectiveWriteTimeoutMs(cfg config.PrinterConfig) int {
	if cfg.WriteTimeoutMs > 0 {
		return cfg.WriteTimeoutMs
	}
	return 10000
}
