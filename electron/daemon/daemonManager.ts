/**
 * DaemonManager
 * Spawns, monitors, and gracefully terminates the Go print daemon binary.
 * The binary is embedded in the Electron app's extraResources at package time.
 */

import { spawn, ChildProcess } from 'child_process';
import * as path from 'path';
import * as fs from 'fs';
import * as http from 'http';
import { app } from 'electron';

const DAEMON_PORT = 19847;
const DAEMON_BASE_URL = `http://127.0.0.1:${DAEMON_PORT}`;
const HEALTH_POLL_INTERVAL_MS = 1000;
const HEALTH_POLL_MAX_ATTEMPTS = 30;      // 30 seconds total startup window
const RESTART_DELAY_MS = 3000;
const MAX_AUTO_RESTARTS = 5;

// ─── Binary resolution ────────────────────────────────────────────────────────

function getBinaryName(): string {
  switch (process.platform) {
    case 'win32':  return 'print-daemon.exe';
    case 'darwin': return 'print-daemon-mac';
    default:       return 'print-daemon-linux';
  }
}

function getBinaryPath(): string {
  const name = getBinaryName();
  if (app.isPackaged) {
    return path.join(process.resourcesPath, 'print-daemon', name);
  }
  // Development: binary should be pre-built into resources/print-daemon/
  return path.join(app.getAppPath(), 'resources', 'print-daemon', name);
}

function getConfigDir(): string {
  return path.join(app.getPath('userData'), 'print-daemon');
}

// ─── Manager ──────────────────────────────────────────────────────────────────

export class DaemonManager {
  private proc: ChildProcess | null = null;
  private restartCount = 0;
  private stopping = false;
  private restartTimer: ReturnType<typeof setTimeout> | null = null;

  async start(): Promise<void> {
    const binPath = getBinaryPath();

    if (!fs.existsSync(binPath)) {
      throw new Error(
        `Print daemon binary not found at: ${binPath}\n` +
        `Run 'npm run build:daemon' to compile it.`
      );
    }

    // Make binary executable on Unix
    if (process.platform !== 'win32') {
      try { fs.chmodSync(binPath, 0o755); } catch (_) { /* non-fatal */ }
    }

    this.spawn(binPath);
    await this.waitForHealthy();
  }

  private spawn(binPath: string): void {
    const configDir = getConfigDir();
    fs.mkdirSync(configDir, { recursive: true });

    console.log(`[DaemonManager] spawning ${binPath}`);

    this.proc = spawn(binPath, ['--port', String(DAEMON_PORT), '--config-dir', configDir], {
      stdio: ['ignore', 'pipe', 'pipe'],
      detached: false,
      windowsHide: true,
    });

    this.proc.stdout?.on('data', (buf: Buffer) => {
      process.stdout.write(`[print-daemon] ${buf}`);
    });
    this.proc.stderr?.on('data', (buf: Buffer) => {
      process.stderr.write(`[print-daemon] ${buf}`);
    });

    this.proc.on('exit', (code, signal) => {
      console.log(`[DaemonManager] process exited (code=${code} signal=${signal})`);
      this.proc = null;
      if (!this.stopping) {
        this.scheduleRestart(binPath);
      }
    });

    this.proc.on('error', (err) => {
      console.error(`[DaemonManager] spawn error: ${err.message}`);
      this.proc = null;
      if (!this.stopping) {
        this.scheduleRestart(binPath);
      }
    });
  }

  private scheduleRestart(binPath: string): void {
    if (this.restartCount >= MAX_AUTO_RESTARTS) {
      console.error(`[DaemonManager] max restarts (${MAX_AUTO_RESTARTS}) reached — giving up`);
      return;
    }
    this.restartCount++;
    console.log(`[DaemonManager] restarting in ${RESTART_DELAY_MS}ms (attempt ${this.restartCount}/${MAX_AUTO_RESTARTS})`);
    this.restartTimer = setTimeout(() => {
      this.spawn(binPath);
    }, RESTART_DELAY_MS);
  }

  /** Polls /health until the daemon responds or timeout expires. */
  private waitForHealthy(): Promise<void> {
    return new Promise((resolve, reject) => {
      let attempts = 0;

      const poll = (): void => {
        this.ping()
          .then(() => {
            console.log('[DaemonManager] daemon is healthy');
            this.restartCount = 0; // reset on successful start
            resolve();
          })
          .catch(() => {
            attempts++;
            if (attempts >= HEALTH_POLL_MAX_ATTEMPTS) {
              reject(new Error('Print daemon did not become ready within the startup window'));
              return;
            }
            setTimeout(poll, HEALTH_POLL_INTERVAL_MS);
          });
      };

      poll();
    });
  }

  /** Send a GET /health to the daemon. Resolves if OK, rejects otherwise. */
  ping(): Promise<void> {
    return new Promise((resolve, reject) => {
      const req = http.get(`${DAEMON_BASE_URL}/health`, { timeout: 1500 }, (res) => {
        let body = '';
        res.on('data', (c: string) => { body += c; });
        res.on('end', () => {
          try {
            const parsed = JSON.parse(body);
            if (parsed.ok) resolve(); else reject(new Error('daemon unhealthy'));
          } catch {
            reject(new Error('bad JSON from daemon'));
          }
        });
      });
      req.on('error', reject);
      req.on('timeout', () => { req.destroy(); reject(new Error('timeout')); });
    });
  }

  /** Forward a request to the daemon and return the parsed JSON body. */
  request<T>(
    method: 'GET' | 'POST' | 'DELETE',
    urlPath: string,
    body?: unknown
  ): Promise<{ ok: boolean; data?: T; error?: string }> {
    return new Promise((resolve, reject) => {
      const payload = body ? JSON.stringify(body) : undefined;
      const options: http.RequestOptions = {
        hostname: '127.0.0.1',
        port: DAEMON_PORT,
        path: urlPath,
        method,
        headers: {
          'Content-Type': 'application/json',
          ...(payload ? { 'Content-Length': Buffer.byteLength(payload) } : {}),
        },
        timeout: 15000,
      };

      const req = http.request(options, (res) => {
        let raw = '';
        res.on('data', (c: string) => { raw += c; });
        res.on('end', () => {
          try {
            resolve(JSON.parse(raw));
          } catch {
            reject(new Error(`invalid JSON response from daemon: ${raw.slice(0, 200)}`));
          }
        });
      });

      req.on('error', reject);
      req.on('timeout', () => { req.destroy(); reject(new Error(`daemon request timeout: ${method} ${urlPath}`)); });

      if (payload) req.write(payload);
      req.end();
    });
  }

  /** Gracefully stop the daemon. Called on app quit. */
  stop(): void {
    this.stopping = true;
    if (this.restartTimer) {
      clearTimeout(this.restartTimer);
      this.restartTimer = null;
    }
    if (!this.proc) return;

    console.log('[DaemonManager] sending SIGTERM to daemon');
    // On Windows, SIGTERM is not supported — use taskkill
    if (process.platform === 'win32') {
      spawn('taskkill', ['/pid', String(this.proc.pid), '/f', '/t'], { stdio: 'ignore' });
    } else {
      this.proc.kill('SIGTERM');
    }

    // Force-kill after 6 seconds if still running
    const forceKill = setTimeout(() => {
      if (this.proc) {
        console.warn('[DaemonManager] daemon did not stop cleanly — force killing');
        this.proc.kill('SIGKILL');
      }
    }, 6000);

    this.proc.once('exit', () => clearTimeout(forceKill));
  }

  isRunning(): boolean {
    return this.proc !== null && !this.proc.killed;
  }
}

// Singleton exported for use across the main process
export const daemonManager = new DaemonManager();
