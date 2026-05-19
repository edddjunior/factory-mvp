import { describe, it, expect } from 'vitest';
import { spawn } from 'node:child_process';
import path from 'node:path';
describe('Graceful Shutdown Functional Test', () => {
    it('should exit with code 0 and log shutdown messages when SIGTERM is received', () => {
        return new Promise((resolve, reject) => {
            const entryPoint = path.join(process.cwd(), 'src/infrastructure/web/server.ts');
            // Use node directly with tsx import to ensure direct signal propagation
            // This avoids npx/shell signal wrapping issues
            const child = spawn('node', ['--import', 'tsx', entryPoint], {
                env: {
                    ...process.env,
                    NODE_ENV: 'test',
                    PORT: '3002', // Unique port for this test
                    DATABASE_URL: 'postgresql://user:pass@localhost:5432/db',
                    JWT_SECRET: 'supersecret-placeholder-at-least-32-chars-long',
                    LOG_LEVEL: 'info',
                },
                detached: false,
            });
            let stdout = '';
            let stderr = '';
            let isShuttingDown = false;
            child.stdout?.on('data', (data) => {
                const output = data.toString();
                stdout += output;
                // Detection of server readiness
                if (output.includes('Server ready') && !isShuttingDown) {
                    isShuttingDown = true;
                    // Use a small delay to ensure the event loop is ready to handle signals
                    setTimeout(() => {
                        child.kill('SIGTERM');
                    }, 1000);
                }
            });
            child.stderr?.on('data', (data) => {
                stderr += data.toString();
            });
            child.on('close', (code, signal) => {
                try {
                    // If the process exited due to our signal, and our handler called process.exit(0),
                    // the code should be 0.
                    expect(code).toBe(0);
                    // Verify our specific test markers
                    expect(stdout).toContain('[TEST_SIGNAL] SIGTERM received');
                    expect(stdout).toContain('[TEST_SIGNAL] HTTP server closed');
                    expect(stdout).toContain('[TEST_SIGNAL] Database connection closed');
                    expect(stdout).toContain('[TEST_SIGNAL] Graceful shutdown completed');
                    resolve(true);
                }
                catch (err) {
                    reject(new Error(`Validation failed. Code: ${code}, Signal: ${signal}\nStdout: ${stdout}\nStderr: ${stderr}\nError: ${err}`));
                }
            });
            child.on('error', (err) => {
                reject(err);
            });
            // Increased timeout for robustness
            setTimeout(() => {
                if (child.exitCode === null) {
                    child.kill('SIGKILL');
                    reject(new Error(`Test timed out waiting for graceful shutdown.\nStdout: ${stdout}\nStderr: ${stderr}`));
                }
            }, 25000);
        });
    }, 30000);
});
//# sourceMappingURL=shutdown.test.js.map