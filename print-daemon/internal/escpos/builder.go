// Package escpos builds ESC/POS byte sequences for thermal printers.
// Supports Arabic text via UTF-8 or CP1256 encoding.
package escpos

import (
	"bytes"
	"fmt"
	"strings"

	"golang.org/x/text/encoding/charmap"
	"golang.org/x/text/transform"
)

// ─── ESC/POS command constants ─────────────────────────────────────────────

var (
	CmdInit            = []byte{0x1B, 0x40}          // ESC @ — initialize printer
	CmdCut             = []byte{0x1D, 0x56, 0x01}    // GS V 1 — partial cut
	CmdCutFull         = []byte{0x1D, 0x56, 0x00}    // GS V 0 — full cut
	CmdFeedLine        = []byte{0x0A}                 // LF
	CmdAlignLeft       = []byte{0x1B, 0x61, 0x00}    // ESC a 0
	CmdAlignCenter     = []byte{0x1B, 0x61, 0x01}    // ESC a 1
	CmdAlignRight      = []byte{0x1B, 0x61, 0x02}    // ESC a 2
	CmdBoldOn          = []byte{0x1B, 0x45, 0x01}    // ESC E 1
	CmdBoldOff         = []byte{0x1B, 0x45, 0x00}    // ESC E 0
	CmdUnderlineOn     = []byte{0x1B, 0x2D, 0x01}    // ESC - 1
	CmdUnderlineOff    = []byte{0x1B, 0x2D, 0x00}    // ESC - 0
	CmdDoubleHeightOn  = []byte{0x1B, 0x21, 0x10}    // ESC ! bit4
	CmdDoubleWidthOn   = []byte{0x1B, 0x21, 0x20}    // ESC ! bit5
	CmdDoubleOn        = []byte{0x1B, 0x21, 0x30}    // ESC ! double height+width
	CmdNormalSize      = []byte{0x1B, 0x21, 0x00}    // ESC ! normal
	CmdCodePageUTF8    = []byte{0x1B, 0x74, 0x3D}    // ESC t 61 — UTF-8 (EPSON TM series)
	CmdCodePageArabic  = []byte{0x1B, 0x74, 0x1C}    // ESC t 28 — Arabic code page 864
	CmdOpenDrawer      = []byte{0x1B, 0x70, 0x00, 0x19, 0xFA} // ESC p 0 — open cash drawer
)

const (
	Cols80mm = 48 // columns on 80mm paper at normal font
	Cols58mm = 32 // columns on 58mm paper at normal font
)

// Builder accumulates ESC/POS bytes for a print job.
type Builder struct {
	buf      bytes.Buffer
	cols     int
	encoding string // "utf8" | "cp1256"
}

// New creates a Builder. cols is typically Cols80mm or Cols58mm.
func New(cols int, encoding string) *Builder {
	b := &Builder{cols: cols, encoding: encoding}
	b.buf.Write(CmdInit)
	if encoding == "cp1256" {
		b.buf.Write(CmdCodePageArabic)
	} else {
		b.buf.Write(CmdCodePageUTF8)
	}
	return b
}

// Bytes returns the accumulated ESC/POS byte sequence.
func (b *Builder) Bytes() []byte {
	return b.buf.Bytes()
}

// ─── Low-level primitives ───────────────────────────────────────────────────

func (b *Builder) Raw(data []byte) *Builder {
	b.buf.Write(data)
	return b
}

func (b *Builder) Feed(lines int) *Builder {
	if lines <= 0 {
		lines = 1
	}
	b.buf.Write([]byte{0x1B, 0x64, byte(lines)}) // ESC d n
	return b
}

func (b *Builder) Cut() *Builder {
	b.buf.Write(CmdCut)
	return b
}

func (b *Builder) CutFull() *Builder {
	b.buf.Write(CmdCutFull)
	return b
}

func (b *Builder) OpenDrawer() *Builder {
	b.buf.Write(CmdOpenDrawer)
	return b
}

// ─── Text helpers ───────────────────────────────────────────────────────────

// Text writes a line of text followed by LF.
func (b *Builder) Text(s string) *Builder {
	b.buf.Write(b.encode(s))
	b.buf.Write(CmdFeedLine)
	return b
}

// TextRaw writes raw text bytes WITHOUT a trailing LF.
func (b *Builder) TextRaw(s string) *Builder {
	b.buf.Write(b.encode(s))
	return b
}

func (b *Builder) Bold(s string) *Builder {
	b.buf.Write(CmdBoldOn)
	b.Text(s)
	b.buf.Write(CmdBoldOff)
	return b
}

func (b *Builder) AlignLeft() *Builder  { b.buf.Write(CmdAlignLeft); return b }
func (b *Builder) AlignCenter() *Builder { b.buf.Write(CmdAlignCenter); return b }
func (b *Builder) AlignRight() *Builder { b.buf.Write(CmdAlignRight); return b }

func (b *Builder) NormalSize() *Builder  { b.buf.Write(CmdNormalSize); return b }
func (b *Builder) DoubleSize() *Builder  { b.buf.Write(CmdDoubleOn); return b }
func (b *Builder) DoubleHeight() *Builder { b.buf.Write(CmdDoubleHeightOn); return b }

// Divider prints a full-width horizontal divider line.
func (b *Builder) Divider() *Builder {
	b.buf.Write(CmdAlignLeft)
	b.Text(strings.Repeat("-", b.cols))
	return b
}

// ─── Receipt-specific helpers ───────────────────────────────────────────────

// BoldTotal prints a full-width bold centered line (used for grand total row).
func (b *Builder) BoldTotal(s string, cols int) *Builder {
	b.buf.Write(CmdBoldOn)
	b.buf.Write(CmdAlignCenter)
	b.buf.Write(b.encode(s))
	b.buf.Write(CmdFeedLine)
	b.buf.Write(CmdBoldOff)
	b.buf.Write(CmdAlignLeft)
	return b
}

// TwoCol prints two strings padded to fill one line: left-aligned + right-aligned.
func (b *Builder) TwoCol(left, right string) *Builder {
	l := runeLen(left)
	r := runeLen(right)
	pad := b.cols - l - r
	if pad < 1 {
		pad = 1
	}
	line := left + strings.Repeat(" ", pad) + right
	// Trim if exceeds cols to avoid wrapping
	if runeLen(line) > b.cols {
		line = runeSlice(line, b.cols)
	}
	b.buf.Write(b.encode(line))
	b.buf.Write(CmdFeedLine)
	return b
}

// ItemRow prints a receipt item row: name | qty | price  — 3 column layout.
func (b *Builder) ItemRow(name string, qty int, unitPrice, total float64, currency string) *Builder {
	right := fmt.Sprintf("%dx%-6.2f %s%.2f", qty, unitPrice, currency, total)
	nameMax := b.cols - runeLen(right) - 1
	if nameMax < 1 {
		nameMax = 1
	}
	if runeLen(name) > nameMax {
		name = runeSlice(name, nameMax-1) + "…"
	}
	pad := b.cols - runeLen(name) - runeLen(right)
	if pad < 1 {
		pad = 1
	}
	line := name + strings.Repeat(" ", pad) + right
	b.buf.Write(b.encode(line))
	b.buf.Write(CmdFeedLine)
	return b
}

// ─── Barcode (CODE128) ─────────────────────────────────────────────────────

// Barcode prints a CODE128 barcode centered on the page.
func (b *Builder) Barcode(data string) *Builder {
	d := []byte(data)
	n := len(d)
	// GS h n — barcode height (default 80 dots)
	b.buf.Write([]byte{0x1D, 0x68, 0x50})
	// GS w n — barcode width (2–6, default 3)
	b.buf.Write([]byte{0x1D, 0x77, 0x02})
	// GS H n — print HRI characters (2 = below barcode)
	b.buf.Write([]byte{0x1D, 0x48, 0x02})
	// GS k m n d1..dn  — m=73 CODE128
	b.buf.Write(CmdAlignCenter)
	b.buf.Write([]byte{0x1D, 0x6B, 0x49, byte(n)})
	b.buf.Write(d)
	b.buf.Write(CmdFeedLine)
	b.buf.Write(CmdAlignLeft)
	return b
}

// QRCode prints a QR code (model 2) centered. maxSize 1–16.
func (b *Builder) QRCode(data string, size byte) *Builder {
	if size < 1 {
		size = 3
	}
	if size > 16 {
		size = 16
	}
	d := []byte(data)
	// Store QR data: GS ( k pL pH cn fn n  d1..dk
	storeLen := len(d) + 3
	pL := byte(storeLen & 0xFF)
	pH := byte(storeLen >> 8)
	b.buf.Write(CmdAlignCenter)
	// Set model 2
	b.buf.Write([]byte{0x1D, 0x28, 0x6B, 0x04, 0x00, 0x31, 0x41, 0x32, 0x00})
	// Set size
	b.buf.Write([]byte{0x1D, 0x28, 0x6B, 0x03, 0x00, 0x31, 0x43, size})
	// Set error correction (M=49)
	b.buf.Write([]byte{0x1D, 0x28, 0x6B, 0x03, 0x00, 0x31, 0x45, 0x31})
	// Store data
	header := []byte{0x1D, 0x28, 0x6B, pL, pH, 0x31, 0x50, 0x30}
	b.buf.Write(header)
	b.buf.Write(d)
	// Print
	b.buf.Write([]byte{0x1D, 0x28, 0x6B, 0x03, 0x00, 0x31, 0x51, 0x30})
	b.buf.Write(CmdFeedLine)
	b.buf.Write(CmdAlignLeft)
	return b
}

// ─── Encoding ───────────────────────────────────────────────────────────────

func (b *Builder) encode(s string) []byte {
	if b.encoding == "cp1256" {
		enc := charmap.Windows1256.NewEncoder()
		out, _, err := transform.Bytes(enc, []byte(s))
		if err != nil {
			// Fallback to UTF-8 on encoding failure
			return []byte(s)
		}
		return out
	}
	return []byte(s)
}

// ─── String utilities ───────────────────────────────────────────────────────

func runeLen(s string) int {
	return len([]rune(s))
}

func runeSlice(s string, n int) string {
	r := []rune(s)
	if n > len(r) {
		n = len(r)
	}
	return string(r[:n])
}
