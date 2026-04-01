// TCP printer: send raw ESC/POS bytes over a TCP socket to port 9100 (or custom).
// This works on ALL platforms and is the recommended connection method for
// network-attached thermal printers (EPSON, BIXOLON, SEWOO, Custom, etc.).
package printer

import (
	"fmt"
	"net"
	"time"

	"github.com/masrpos/print-daemon/internal/config"
	"github.com/masrpos/print-daemon/internal/logger"
)

type tcpPrinter struct {
	cfg config.PrinterConfig
	log *logger.Logger
}

func newTCP(cfg config.PrinterConfig, log *logger.Logger) Printer {
	return &tcpPrinter{cfg: cfg, log: log}
}

func (p *tcpPrinter) Name() string { return p.cfg.Name }

func (p *tcpPrinter) Print(data []byte) error {
	addr := fmt.Sprintf("%s:%d", p.cfg.Host, p.effectivePort())

	connectTimeout := time.Duration(p.effectiveConnectTimeout()) * time.Millisecond
	writeTimeout := time.Duration(p.effectiveWriteTimeout()) * time.Millisecond

	p.log.Debug("printer/tcp", fmt.Sprintf("connecting to %s (timeout=%v)", addr, connectTimeout))

	conn, err := net.DialTimeout("tcp", addr, connectTimeout)
	if err != nil {
		return fmt.Errorf("tcp connect to %s: %w", addr, err)
	}
	defer func() { _ = conn.Close() }()

	if err := conn.SetWriteDeadline(time.Now().Add(writeTimeout)); err != nil {
		return fmt.Errorf("set write deadline: %w", err)
	}

	n, err := conn.Write(data)
	if err != nil {
		return fmt.Errorf("tcp write to %s: %w", addr, err)
	}

	p.log.Debug("printer/tcp", fmt.Sprintf("sent %d bytes to %s", n, addr))
	return nil
}

func (p *tcpPrinter) Ping() error {
	addr := fmt.Sprintf("%s:%d", p.cfg.Host, p.effectivePort())
	timeout := time.Duration(p.effectiveConnectTimeout()) * time.Millisecond
	conn, err := net.DialTimeout("tcp", addr, timeout)
	if err != nil {
		return fmt.Errorf("ping %s: %w", addr, err)
	}
	_ = conn.Close()
	return nil
}

func (p *tcpPrinter) effectivePort() int {
	if p.cfg.Port > 0 {
		return p.cfg.Port
	}
	return 9100
}

func (p *tcpPrinter) effectiveConnectTimeout() int {
	if p.cfg.ConnectTimeoutMs > 0 {
		return p.cfg.ConnectTimeoutMs
	}
	return 3000
}

func (p *tcpPrinter) effectiveWriteTimeout() int {
	if p.cfg.WriteTimeoutMs > 0 {
		return p.cfg.WriteTimeoutMs
	}
	return 5000
}
