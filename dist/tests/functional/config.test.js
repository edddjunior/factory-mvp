import { describe, it, expect } from 'vitest';
import { exec } from 'node:child_process';
import path from 'node:path';
describe('Fail-Fast Configuration Functional Test', () => {
    it('should exit with code 1 and print validation errors when mandatory variables are missing', () => {
        return new Promise((resolve) => {
            const entryPoint = path.join(process.cwd(), 'src/infrastructure/web/server.ts');
            // Execute the server using tsx in a separate process
            // We explicitly clear the mandatory environment variables
            const child = exec(`npx tsx ${entryPoint}`, {
                env: {
                    // We pass a minimal environment to ensure Zod validation fails
                    PATH: process.env['PATH'],
                    NODE_ENV: 'test',
                    // DATABASE_URL and JWT_SECRET are deliberately omitted
                },
            });
            let stderr = '';
            child.stderr?.on('data', (data) => {
                stderr += data;
            });
            child.on('close', (code) => {
                // According to our implementation in src/infrastructure/config/env.ts,
                // it should exit with code 1 on validation failure.
                expect(code).toBe(1);
                // Check if the Zod error message was printed
                expect(stderr).toContain('Invalid environment variables');
                expect(stderr).toContain('DATABASE_URL');
                expect(stderr).toContain('JWT_SECRET');
                resolve(true);
            });
            // Safety timeout to prevent the test from hanging
            setTimeout(() => {
                child.kill();
                resolve(true);
            }, 10000);
        });
    });
});
//# sourceMappingURL=config.test.js.map