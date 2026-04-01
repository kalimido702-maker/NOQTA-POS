package config

import (
	"encoding/json"
	"os"
	"path/filepath"
	"sync"
)

// PrinterConnectionType defines how we physically talk to the printer.
type PrinterConnectionType string

const (
	ConnectionTCP      PrinterConnectionType = "tcp"      // Raw TCP/9100 socket — ESC/POS direct
	ConnectionWindows  PrinterConnectionType = "windows"  // Windows Spooler via winspool.drv (WinAPI)
	ConnectionCUPS     PrinterConnectionType = "cups"     // macOS/Linux CUPS via lpr
)

type PrinterConfig struct {
	ID             string                `json:"id"`
	Name           string                `json:"name"`
	ConnectionType PrinterConnectionType `json:"connectionType"`
	// TCP fields
	Host string `json:"host,omitempty"`
	Port int    `json:"port,omitempty"` // default 9100
	// Windows Spooler / CUPS fields
	SystemName string `json:"systemName,omitempty"` // Windows printer name or CUPS queue name
	// Paper config
	PaperWidth   string `json:"paperWidth"`   // "80mm" | "58mm"
	CharEncoding string `json:"charEncoding"` // "utf8" | "cp1256" (Arabic Windows)
	Enabled      bool   `json:"enabled"`
	IsDefault    bool   `json:"isDefault"`
	// Connection timeouts (ms)
	ConnectTimeoutMs int `json:"connectTimeoutMs"` // default 3000
	WriteTimeoutMs   int `json:"writeTimeoutMs"`   // default 5000
}

type QueueConfig struct {
	MaxRetries   int `json:"maxRetries"`
	RetryDelayMs int `json:"retryDelayMs"` // base delay, doubles on each retry
	MaxQueueSize int `json:"maxQueueSize"`
}

type LoggingConfig struct {
	Level         string `json:"level"`
	MaxFileSizeMb int    `json:"maxFileSizeMb"`
	MaxFiles      int    `json:"maxFiles"`
}

type Config struct {
	HTTPPort int             `json:"httpPort"`
	Printers []PrinterConfig `json:"printers"`
	Queue    QueueConfig     `json:"queue"`
	Logging  LoggingConfig   `json:"logging"`

	// Runtime-only — not persisted
	DataDir    string `json:"-"`
	LogDir     string `json:"-"`
	ConfigPath string `json:"-"`

	mu sync.RWMutex `json:"-"`
}

func defaults() *Config {
	return &Config{
		HTTPPort: 19847,
		Printers: []PrinterConfig{},
		Queue: QueueConfig{
			MaxRetries:   3,
			RetryDelayMs: 2000,
			MaxQueueSize: 200,
		},
		Logging: LoggingConfig{
			Level:         "info",
			MaxFileSizeMb: 10,
			MaxFiles:      3,
		},
	}
}

func Load(overrideDir string) (*Config, error) {
	base, err := resolveBase(overrideDir)
	if err != nil {
		return nil, err
	}
	if err := os.MkdirAll(base, 0755); err != nil {
		return nil, err
	}
	logDir := filepath.Join(base, "logs")
	if err := os.MkdirAll(logDir, 0755); err != nil {
		return nil, err
	}

	cfgPath := filepath.Join(base, "config.json")
	cfg := defaults()
	cfg.DataDir = base
	cfg.LogDir = logDir
	cfg.ConfigPath = cfgPath

	data, err := os.ReadFile(cfgPath)
	if os.IsNotExist(err) {
		return cfg, cfg.Save()
	}
	if err != nil {
		return nil, err
	}
	if err := json.Unmarshal(data, cfg); err != nil {
		return nil, err
	}
	cfg.DataDir = base
	cfg.LogDir = logDir
	cfg.ConfigPath = cfgPath
	return cfg, nil
}

func (c *Config) Save() error {
	c.mu.Lock()
	defer c.mu.Unlock()
	return c.saveUnsafe()
}

func (c *Config) GetPrinter(id string) (PrinterConfig, bool) {
	c.mu.RLock()
	defer c.mu.RUnlock()
	for _, p := range c.Printers {
		if p.ID == id {
			return p, true
		}
	}
	return PrinterConfig{}, false
}

func (c *Config) GetDefaultPrinter() (PrinterConfig, bool) {
	c.mu.RLock()
	defer c.mu.RUnlock()
	for _, p := range c.Printers {
		if p.IsDefault && p.Enabled {
			return p, true
		}
	}
	for _, p := range c.Printers {
		if p.Enabled {
			return p, true
		}
	}
	return PrinterConfig{}, false
}

func (c *Config) ListPrinters() []PrinterConfig {
	c.mu.RLock()
	defer c.mu.RUnlock()
	out := make([]PrinterConfig, len(c.Printers))
	copy(out, c.Printers)
	return out
}

func (c *Config) UpsertPrinter(p PrinterConfig) error {
	c.mu.Lock()
	defer c.mu.Unlock()
	for i, existing := range c.Printers {
		if existing.ID == p.ID {
			c.Printers[i] = p
			return c.saveUnsafe()
		}
	}
	c.Printers = append(c.Printers, p)
	return c.saveUnsafe()
}

func (c *Config) RemovePrinter(id string) error {
	c.mu.Lock()
	defer c.mu.Unlock()
	out := c.Printers[:0]
	for _, p := range c.Printers {
		if p.ID != id {
			out = append(out, p)
		}
	}
	c.Printers = out
	return c.saveUnsafe()
}

func (c *Config) saveUnsafe() error {
	data, err := json.MarshalIndent(c, "", "  ")
	if err != nil {
		return err
	}
	return os.WriteFile(c.ConfigPath, data, 0644)
}

func resolveBase(override string) (string, error) {
	if override != "" {
		return override, nil
	}
	dir, err := os.UserConfigDir()
	if err != nil {
		return "", err
	}
	return filepath.Join(dir, "masr-pos", "print-daemon"), nil
}
