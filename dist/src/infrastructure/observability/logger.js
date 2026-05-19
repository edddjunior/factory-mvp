import pino from 'pino';
import { env } from '../config/env.js';
export const logger = pino({
    level: env.LOG_LEVEL,
    transport: env.NODE_ENV === 'development'
        ? {
            target: 'pino-pretty',
            options: {
                colorize: true,
            },
        }
        : undefined,
    base: {
        env: env.NODE_ENV,
        service: 'elite-api',
    },
});
//# sourceMappingURL=logger.js.map