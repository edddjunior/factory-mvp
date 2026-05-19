import { Router } from 'express';
import { db } from '../../persistence/database.js';
const router = Router();
router.get('/live', (_, res) => {
    res.status(200).json({ status: 'live' });
});
router.get('/ready', async (_, res) => {
    try {
        // Basic ping to verify DB connection
        await db.$queryRaw `SELECT 1`;
        res.status(200).json({
            status: 'ready',
            database: 'connected',
        });
    }
    catch (error) {
        res.status(503).json({
            status: 'down',
            database: 'disconnected',
        });
    }
});
export { router as healthRouter };
//# sourceMappingURL=health-routes.js.map