package main

import (
	"context"
	"flag"
	"fmt"
	"net"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/masrpos/print-daemon/internal/config"
	"github.com/masrpos/print-daemon/internal/logger"
	"github.com/masrpos/print-daemon/internal/queue"
	"github.com/masrpos/print-daemon/internal/server"
)

const version = "1.0.0"

func main() {
	var port int
	var configDir string

	flag.IntVar(&port, "port", 19847, "HTTP server port")
	flag.StringVar(&configDir, "config-dir", "", "Config/data directory override")
	flag.Parse()

	cfg, err := config.Load(configDir)
	if err != nil {
		fmt.Fprintf(os.Stderr, "[FATAL] failed to load config: %v\n", err)
		os.Exit(1)
	}
	if port != 0 {
		cfg.HTTPPort = port
	}

	log := logger.New(cfg.LogDir, cfg.Logging.Level)
	log.Info("main", fmt.Sprintf("Masr Print Daemon v%s starting on port %d", version, cfg.HTTPPort))

	// Prevent duplicate daemon instances on same port
	addr := fmt.Sprintf("127.0.0.1:%d", cfg.HTTPPort)
	if portInUse(addr) {
		log.Error("main", fmt.Sprintf("port %d already in use — daemon may already be running", cfg.HTTPPort))
		os.Exit(1)
	}

	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()

	jq, err := queue.New(cfg, log)
	if err != nil {
		log.Error("main", fmt.Sprintf("failed to initialize queue: %v", err))
		os.Exit(1)
	}

	srv := server.New(cfg, jq, log, version)

	go jq.Run(ctx)

	go func() {
		if err := srv.Start(addr); err != nil {
			log.Error("main", fmt.Sprintf("HTTP server fatal error: %v", err))
			cancel()
		}
	}()

	log.Info("main", fmt.Sprintf("daemon ready — http://%s", addr))
	writePID(cfg.DataDir)

	sigCh := make(chan os.Signal, 1)
	signal.Notify(sigCh, syscall.SIGTERM, syscall.SIGINT)

	select {
	case sig := <-sigCh:
		log.Info("main", fmt.Sprintf("received signal %v — shutting down", sig))
	case <-ctx.Done():
		log.Info("main", "context cancelled — shutting down")
	}

	cancel()

	shutCtx, shutCancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer shutCancel()

	if err := srv.Stop(shutCtx); err != nil {
		log.Warn("main", fmt.Sprintf("server shutdown error: %v", err))
	}

	jq.WaitDrain(shutCtx)
	removePID(cfg.DataDir)
	log.Info("main", "daemon stopped cleanly")
}

func portInUse(addr string) bool {
	ln, err := net.Listen("tcp", addr)
	if err != nil {
		return true
	}
	_ = ln.Close()
	return false
}

func writePID(dir string) {
	_ = os.WriteFile(fmt.Sprintf("%s/daemon.pid", dir), []byte(fmt.Sprintf("%d", os.Getpid())), 0644)
}

func removePID(dir string) {
	_ = os.Remove(fmt.Sprintf("%s/daemon.pid", dir))
}
