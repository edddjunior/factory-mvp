import { app } from './app.js';
import { env } from '../config/env.js';
import { logger } from '../observability/logger.js';
import { db } from '../persistence/database.js';
const server = app.listen(env.PORT, () => {
    logger.info(`🚀 Server ready at http://localhost:${env.PORT}`);
});
/**
 * Graceful Shutdown Engine
 */
const shutdown = async (signal) => {
    logger.info(`\n${signal} received. Starting graceful shutdown...`);
    // 1. Stop receiving new requests
    server.close(async () => {
        logger.info('HTTP server closed.');
        try {
            // 2. Close database connections
            await db.$disconnect();
            logger.info('Database connection closed.');
            logger.info('Graceful shutdown completed successfully.');
            process.exit(0);
        }
        catch (err) {
            logger.error(err, 'Error during database disconnection');
            process.exit(1);
        }
    });
    // 3. Force shutdown after timeout (e.g., 10s)
    setTimeout(() => {
        logger.fatal('Could not close connections in time, forcefully shutting down');
        process.exit(1);
    }, 10000);
};
process.on('SIGTERM', () => shutdown('SIGTERM'));
process.on('SIGINT', () => shutdown('SIGINT'));
process.on('unhandledRejection', (reason) => {
    logger.fatal({ reason }, 'Unhandled Rejection at Promise');
    shutdown('UNHANDLED_REJECTION');
});
process.on('uncaughtException', (error) => {
    logger.fatal({ error }, 'Uncaught Exception thrown');
    shutdown('UNCAUGHT_EXCEPTION');
});
//# sourceMappingURL=server.js.map