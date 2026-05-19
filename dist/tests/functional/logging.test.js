import { describe, it, expect, vi, beforeEach } from 'vitest';
import request from 'supertest';
// 1. Hoist the log capture array
const { logEntries } = vi.hoisted(() => {
    return { logEntries: [] };
});
// 2. Mock the logger with an internal stream
vi.mock('../../src/infrastructure/observability/logger.js', async () => {
    const { Writable } = await import('node:stream');
    const { default: pino } = await import('pino');
    const logStream = new Writable({
        write(chunk, _encoding, callback) {
            try {
                logEntries.push(JSON.parse(chunk.toString()));
            }
            catch {
                // Ignore non-JSON logs
            }
            callback();
        },
    });
    const mockLogger = pino({}, logStream);
    return {
        logger: mockLogger,
    };
});
// Mock the database client
vi.mock('../../src/infrastructure/persistence/database.js', () => ({
    db: {
        $queryRaw: vi.fn(),
    },
}));
// Now import the app
import { app } from '../../src/infrastructure/web/app.js';
describe('Logging & Correlation Functional Tests', () => {
    beforeEach(() => {
        logEntries.length = 0;
        vi.clearAllMocks();
    });
    it('should include x-correlation-id in response headers and logs', async () => {
        const response = await request(app).get('/health/live');
        // 1. Validate Header
        const correlationId = response.headers['x-correlation-id'];
        expect(correlationId).toBeDefined();
        expect(typeof correlationId).toBe('string');
        // 2. Validate Logs
        expect(logEntries.length).toBeGreaterThan(0);
        const logEntry = logEntries.find((log) => log.reqId === correlationId ||
            (log.req && log.req.id === correlationId) ||
            log.id === correlationId);
        expect(logEntry).toBeDefined();
        expect(logEntry.env).toBeUndefined(); // Simple pino doesn't have our base config unless we add it
    });
    it('should propagate correlation ID from request header to response and logs', async () => {
        const customId = 'custom-correlation-id-123';
        const response = await request(app)
            .get('/health/live')
            .set('x-correlation-id', customId);
        // 1. Validate Header
        expect(response.headers['x-correlation-id']).toBe(customId);
        // 2. Validate Logs
        const logEntry = logEntries.find((log) => log.reqId === customId ||
            (log.req && log.req.id === customId) ||
            log.id === customId);
        expect(logEntry).toBeDefined();
        expect(logEntry.req.id).toBe(customId);
    });
});
//# sourceMappingURL=logging.test.js.map