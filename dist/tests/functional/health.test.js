import { describe, it, expect, vi, beforeEach } from 'vitest';
import request from 'supertest';
import { app } from '../../src/infrastructure/web/app.js';
import { db } from '../../src/infrastructure/persistence/database.js';
// Mock the database client
vi.mock('../../src/infrastructure/persistence/database.js', () => ({
    db: {
        $queryRaw: vi.fn(),
    },
}));
describe('Health Check Functional Tests', () => {
    beforeEach(() => {
        vi.clearAllMocks();
    });
    describe('GET /health/live', () => {
        it('should return 200 and status live', async () => {
            const response = await request(app).get('/health/live');
            expect(response.status).toBe(200);
            expect(response.body).toEqual({ status: 'live' });
        });
    });
    describe('GET /health/ready', () => {
        it('should return 200 and database connected when DB is up', async () => {
            // Setup mock to succeed
            vi.mocked(db.$queryRaw).mockResolvedValueOnce([{ '1': 1 }]);
            const response = await request(app).get('/health/ready');
            expect(response.status).toBe(200);
            expect(response.body).toEqual({
                status: 'ready',
                database: 'connected',
            });
            expect(db.$queryRaw).toHaveBeenCalledWith(expect.anything());
        });
        it('should return 503 and database disconnected when DB is down', async () => {
            // Setup mock to fail
            vi.mocked(db.$queryRaw).mockRejectedValueOnce(new Error('Database connection failed'));
            const response = await request(app).get('/health/ready');
            expect(response.status).toBe(503);
            expect(response.body).toEqual({
                status: 'down',
                database: 'disconnected',
            });
        });
    });
});
//# sourceMappingURL=health.test.js.map