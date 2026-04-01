//go:build windows

// Windows-native printer backend.
// Uses winspool.drv WinAPI to send a RAW document directly to a Windows-managed
// printer (USB, LPT, shared network, etc.).  The RAW data type bypasses GDI
// rendering entirely — the exact ESC/POS bytes reach the printer unchanged.
package printer

import (
	"fmt"
	"syscall"
	"unsafe"

	"github.com/masrpos/print-daemon/internal/config"
	"github.com/masrpos/print-daemon/internal/logger"
	"golang.org/x/sys/windows"
)

// ─── winspool.drv lazy-loaded procedures ────────────────────────────────────

var (
	modWinspool         = windows.NewLazySystemDLL("winspool.drv")
	procOpenPrinterW    = modWinspool.NewProc("OpenPrinterW")
	procClosePrinter    = modWinspool.NewProc("ClosePrinter")
	procStartDocPrinterW = modWinspool.NewProc("StartDocPrinterW")
	procEndDocPrinter   = modWinspool.NewProc("EndDocPrinter")
	procStartPagePrinter = modWinspool.NewProc("StartPagePrinter")
	procEndPagePrinter  = modWinspool.NewProc("EndPagePrinter")
	procWritePrinter    = modWinspool.NewProc("WritePrinter")
)

// DOC_INFO_1W — matches the Windows DOC_INFO_1 struct (Unicode).
type docInfo1 struct {
	DocName    *uint16
	OutputFile *uint16
	DataType   *uint16
}

type windowsPrinter struct {
	cfg config.PrinterConfig
	log *logger.Logger
}

func newWindows(cfg config.PrinterConfig, log *logger.Logger) (Printer, error) {
	if cfg.SystemName == "" {
		return nil, fmt.Errorf("windows printer %q: systemName must be set to the Windows printer name", cfg.Name)
	}
	return &windowsPrinter{cfg: cfg, log: log}, nil
}

func (p *windowsPrinter) Name() string { return p.cfg.Name }

func (p *windowsPrinter) Print(data []byte) error {
	printerName, err := syscall.UTF16PtrFromString(p.cfg.SystemName)
	if err != nil {
		return fmt.Errorf("encode printer name: %w", err)
	}

	// OpenPrinter
	var hPrinter windows.Handle
	r1, _, lastErr := procOpenPrinterW.Call(
		uintptr(unsafe.Pointer(printerName)),
		uintptr(unsafe.Pointer(&hPrinter)),
		0,
	)
	if r1 == 0 {
		return fmt.Errorf("OpenPrinter(%q): %w", p.cfg.SystemName, lastErr)
	}
	defer func() {
		procClosePrinter.Call(uintptr(hPrinter)) //nolint:errcheck
	}()

	// Build DOC_INFO_1 with DataType = "RAW" — sends bytes verbatim
	docName, _ := syscall.UTF16PtrFromString("Masr POS Print Job")
	dataType, _ := syscall.UTF16PtrFromString("RAW")
	di := docInfo1{
		DocName:    docName,
		OutputFile: nil,
		DataType:   dataType,
	}

	// StartDocPrinter
	r1, _, lastErr = procStartDocPrinterW.Call(
		uintptr(hPrinter),
		1,
		uintptr(unsafe.Pointer(&di)),
	)
	if r1 == 0 {
		return fmt.Errorf("StartDocPrinter(%q): %w", p.cfg.SystemName, lastErr)
	}
	defer func() {
		procEndDocPrinter.Call(uintptr(hPrinter)) //nolint:errcheck
	}()

	// StartPagePrinter
	r1, _, lastErr = procStartPagePrinter.Call(uintptr(hPrinter))
	if r1 == 0 {
		return fmt.Errorf("StartPagePrinter(%q): %w", p.cfg.SystemName, lastErr)
	}
	defer func() {
		procEndPagePrinter.Call(uintptr(hPrinter)) //nolint:errcheck
	}()

	// WritePrinter
	var written uint32
	r1, _, lastErr = procWritePrinter.Call(
		uintptr(hPrinter),
		uintptr(unsafe.Pointer(&data[0])),
		uintptr(len(data)),
		uintptr(unsafe.Pointer(&written)),
	)
	if r1 == 0 {
		return fmt.Errorf("WritePrinter(%q): %w", p.cfg.SystemName, lastErr)
	}
	if int(written) != len(data) {
		return fmt.Errorf("WritePrinter(%q): wrote %d of %d bytes", p.cfg.SystemName, written, len(data))
	}

	p.log.Debug("printer/windows", fmt.Sprintf("wrote %d bytes to Windows printer %q", written, p.cfg.SystemName))
	return nil
}

func (p *windowsPrinter) Ping() error {
	// Attempt to open the printer handle to verify it exists and is reachable
	printerName, err := syscall.UTF16PtrFromString(p.cfg.SystemName)
	if err != nil {
		return err
	}
	var hPrinter windows.Handle
	r1, _, lastErr := procOpenPrinterW.Call(
		uintptr(unsafe.Pointer(printerName)),
		uintptr(unsafe.Pointer(&hPrinter)),
		0,
	)
	if r1 == 0 {
		return fmt.Errorf("ping OpenPrinter(%q): %w", p.cfg.SystemName, lastErr)
	}
	procClosePrinter.Call(uintptr(hPrinter)) //nolint:errcheck
	return nil
}
