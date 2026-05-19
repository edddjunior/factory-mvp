import { describe, it, expect, vi } from 'vitest';
import request from 'supertest';
import { app } from '../../src/infrastructure/web/app.js';
// Mock the database client to avoid Prisma initialization errors
vi.mock('../../src/infrastructure/persistence/database.js', () => ({
    db: {
        $queryRaw: vi.fn(),
    },
}));
describe('Security Functional Tests', () => {
    describe('Helmet Security Headers', () => {
        it('should include mandatory security headers in the response', async () => {
            const response = await request(app).get('/health/live');
            // Check for key Helmet headers
            expect(response.headers['x-content-type-options']).toBe('nosniff');
            expect(response.headers['x-frame-options']).toBe('SAMEORIGIN');
            expect(response.headers['content-security-policy']).toBeDefined();
            expect(response.headers['strict-transport-security']).toBeDefined();
            expect(response.headers['x-dns-prefetch-control']).toBe('off');
        });
    });
    describe('Rate Limiting', () => {
        it('should eventually return 429 Too Many Requests', async () => {
            // The app is configured with a limit of 100 requests per 15 minutes.
            // We make requests until we hit the 429 status.
            // This is more robust than assuming exactly 101 requests since other tests
            // might have already consumed some of the quota for the current process/IP.
            let lastStatus = 0;
            let attempts = 0;
            const maxAttempts = 110;
            while (lastStatus !== 429 && attempts < maxAttempts) {
                const res = await request(app).get('/health/live');
                lastStatus = res.status;
                attempts++;
                if (lastStatus === 429) {
                    expect(res.body).toEqual({
                        error: 'Too many requests, please try again later.',
                    });
                }
            }
            expect(lastStatus).toBe(429);
        }, 30000);
    });
});
//# sourceMappingURL=security.test.js.map