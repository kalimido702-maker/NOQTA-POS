package logger

import (
	"fmt"
	"os"
	"path/filepath"
	"sync"
	"time"
)

type Level int

const (
	LevelDebug Level = iota
	LevelInfo
	LevelWarn
	LevelError
)

func parseLevel(s string) Level {
	switch s {
	case "debug":
		return LevelDebug
	case "warn":
		return LevelWarn
	case "error":
		return LevelError
	default:
		return LevelInfo
	}
}

func levelName(l Level) string {
	switch l {
	case LevelDebug:
		return "DEBUG"
	case LevelWarn:
		return "WARN "
	case LevelError:
		return "ERROR"
	default:
		return "INFO "
	}
}

type Logger struct {
	mu      sync.Mutex
	level   Level
	file    *os.File
	logPath string
	maxSize int64
}

func New(logDir string, levelStr string) *Logger {
	_ = os.MkdirAll(logDir, 0755)
	logPath := filepath.Join(logDir, "daemon.log")
	f, _ := os.OpenFile(logPath, os.O_APPEND|os.O_CREATE|os.O_WRONLY, 0644)
	return &Logger{
		level:   parseLevel(levelStr),
		file:    f,
		logPath: logPath,
		maxSize: 10 * 1024 * 1024,
	}
}

func (l *Logger) log(lvl Level, module, msg string) {
	if lvl < l.level {
		return
	}
	ts := time.Now().Format("2006-01-02T15:04:05.000Z07:00")
	line := fmt.Sprintf("[%s] [%s] [%s] %s\n", ts, levelName(lvl), module, msg)

	l.mu.Lock()
	defer l.mu.Unlock()

	if lvl >= LevelWarn {
		_, _ = os.Stderr.WriteString(line)
	} else {
		_, _ = os.Stdout.WriteString(line)
	}

	if l.file != nil {
		_, _ = l.file.WriteString(line)
		l.rotateIfNeeded()
	}
}

func (l *Logger) rotateIfNeeded() {
	if l.file == nil {
		return
	}
	info, err := l.file.Stat()
	if err != nil || info.Size() < l.maxSize {
		return
	}
	_ = l.file.Close()
	_ = os.Rename(l.logPath, l.logPath+".1")
	f, err := os.OpenFile(l.logPath, os.O_APPEND|os.O_CREATE|os.O_WRONLY, 0644)
	if err == nil {
		l.file = f
	}
}

func (l *Logger) Debug(module, msg string) { l.log(LevelDebug, module, msg) }
func (l *Logger) Info(module, msg string)  { l.log(LevelInfo, module, msg) }
func (l *Logger) Warn(module, msg string)  { l.log(LevelWarn, module, msg) }
func (l *Logger) Error(module, msg string) { l.log(LevelError, module, msg) }
