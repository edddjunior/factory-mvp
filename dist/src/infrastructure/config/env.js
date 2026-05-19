import { z } from 'zod';
const envSchema = z.object({
    PORT: z.coerce.number().default(3000),
    NODE_ENV: z.enum(['development', 'production', 'test']).default('development'),
    DATABASE_URL: z.string().url(),
    JWT_SECRET: z.string().min(32),
    LOG_LEVEL: z.enum(['fatal', 'error', 'warn', 'info', 'debug', 'trace', 'silent']).default('info'),
});
const _env = envSchema.safeParse(process.env);
if (!_env.success) {
    // Use console.error only for initialization failure as per constitution (fail-fast)
    // before the logger is ready.
    console.error('❌ Invalid environment variables:', JSON.stringify(_env.error.format(), null, 2));
    process.exit(1);
}
export const env = _env.data;
//# sourceMappingURL=env.js.map