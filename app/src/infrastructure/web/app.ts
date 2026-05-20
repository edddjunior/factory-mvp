import express, { Request, Response, NextFunction } from 'express';
import helmet from 'helmet';
import cors from 'cors';
import compression from 'compression';
import { rateLimit } from 'express-rate-limit';
import { pinoHttp } from 'pino-http';
import { randomUUID } from 'node:crypto';

import { env } from '../config/env.js';
import { logger } from '../observability/logger.js';
import { healthRouter } from './routes/health-routes.js';
import { AppError } from '../../domain/errors/app-error.js';

const app = express();

// 1. Observability (Correlation ID and Logging)
app.use(
  pinoHttp({
    logger,
    genReqId: (req) => req.headers['x-correlation-id'] || randomUUID(),
  }),
);

app.use((req, res, next) => {
  res.setHeader('x-correlation-id', req.id as string);
  next();
});

// 2. Security Middlewares
app.use(helmet());
app.use(
  cors({
    origin: env.NODE_ENV === 'production' ? ['https://your-domain.com'] : '*',
    methods: ['GET', 'POST', 'PUT', 'DELETE', 'PATCH'],
    allowedHeaders: ['Content-Type', 'Authorization', 'x-correlation-id'],
  }),
);
app.use(compression());
app.use(express.json());

// 3. Rate Limiting
app.use(
  rateLimit({
    windowMs: 15 * 60 * 1000, // 15 minutes
    max: 100, // limit each IP to 100 requests per windowMs
    message: { error: 'Too many requests, please try again later.' },
    standardHeaders: true,
    legacyHeaders: false,
  }),
);

// 4. Routes
app.use('/health', healthRouter);

// 5. Global Error Handler
app.use((err: Error, req: Request, res: Response, _next: NextFunction) => {
  const correlationId = req.id;

  if (err instanceof AppError) {
    logger.warn(
      {
        correlationId,
        statusCode: err.statusCode,
        message: err.message,
        path: req.path,
      },
      'Operational error',
    );

    return res.status(err.statusCode).json({
      error: err.message,
      correlationId,
    });
  }

  logger.error(
    {
      err: {
        message: err.message,
        stack: env.NODE_ENV === 'development' ? err.stack : undefined,
      },
      correlationId,
      path: req.path,
      method: req.method,
    },
    'Unhandled request error',
  );

  const message = env.NODE_ENV === 'production' ? 'Internal Server Error' : err.message;

  res.status(500).json({
    error: message,
    correlationId,
  });

  return;
});

export { app };
