/**
 * Printer Handler
 * All print operations are proxied to the native Go print daemon via HTTP.
 * The daemon binary runs as a separate OS process, communicates over
 * localhost:19847, and uses platform-native APIs for actual printing.
 */

import { ipcMain } from 'electron';
import { daemonManager } from '../daemon/daemonManager.js';

export function registerPrinterHandlers(): void {

    // ── Printer config ──────────────────────────────────────────────────────

    ipcMain.handle('printer:list', async () => {
        const resp = await daemonManager.request('GET', '/printers');
        return resp;
    });

    ipcMain.handle('printer:add', async (_event, printerConfig: unknown) => {
        const resp = await daemonManager.request('POST', '/printers', printerConfig);
        return resp;
    });

    ipcMain.handle('printer:remove', async (_event, printerId: string) => {
        const resp = await daemonManager.request('DELETE', `/printers/${encodeURIComponent(printerId)}`);
        return resp;
    });

    // ── Print jobs ──────────────────────────────────────────────────────────

    ipcMain.handle('printer:submitJob', async (_event, job: unknown) => {
        const resp = await daemonManager.request('POST', '/jobs', job);
        return resp;
    });

    ipcMain.handle('printer:getJob', async (_event, jobId: string) => {
        const resp = await daemonManager.request('GET', `/jobs/${encodeURIComponent(jobId)}`);
        return resp;
    });

    ipcMain.handle('printer:listJobs', async () => {
        const resp = await daemonManager.request('GET', '/jobs');
        return resp;
    });

    ipcMain.handle('printer:cancelJob', async (_event, jobId: string) => {
        const resp = await daemonManager.request('POST', `/jobs/${encodeURIComponent(jobId)}/cancel`);
        return resp;
    });

    // ── Daemon health ───────────────────────────────────────────────────────

    ipcMain.handle('printer:health', async () => {
        try {
            await daemonManager.ping();
            return { ok: true, running: true };
        } catch (err: any) {
            return { ok: false, running: false, error: err.message };
        }
    });
}

export function unregisterPrinterHandlers(): void {
    ipcMain.removeHandler('printer:list');
    ipcMain.removeHandler('printer:add');
    ipcMain.removeHandler('printer:remove');
    ipcMain.removeHandler('printer:submitJob');
    ipcMain.removeHandler('printer:getJob');
    ipcMain.removeHandler('printer:listJobs');
    ipcMain.removeHandler('printer:cancelJob');
    ipcMain.removeHandler('printer:health');
}
