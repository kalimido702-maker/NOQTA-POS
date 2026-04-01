// Package printer defines the Printer interface and the factory that
// instantiates the correct native backend based on config.
package printer

import (
	"fmt"

	"github.com/masrpos/print-daemon/internal/config"
	"github.com/masrpos/print-daemon/internal/logger"
)

// Printer is the single abstraction every backend must satisfy.
type Printer interface {
	// Print sends raw bytes to the physical printer.
	Print(data []byte) error
	// Ping tests reachability without printing anything.
	Ping() error
	// Name returns the human-readable printer name from config.
	Name() string
}

// New returns the appropriate native printer backend for the given config.
func New(cfg config.PrinterConfig, log *logger.Logger) (Printer, error) {
	switch cfg.ConnectionType {
	case config.ConnectionTCP:
		return newTCP(cfg, log), nil
	case config.ConnectionWindows:
		return newWindows(cfg, log)
	case config.ConnectionCUPS:
		return newCUPS(cfg, log)
	default:
		return nil, fmt.Errorf("unknown connection type: %q", cfg.ConnectionType)
	}
}
