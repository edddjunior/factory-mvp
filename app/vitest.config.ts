import { defineConfig } from 'vitest/config';
import { loadEnvFile } from 'node:process';

// Load root SSOT .env using native Node support
try {
  loadEnvFile('.env');
} catch (e) {
  console.warn('Warning: Could not load root .env file');
}

export default defineConfig({
  test: {
    globals: true,
    environment: 'node',
    coverage: {
      provider: 'v8',
      reporter: ['text', 'json', 'html'],
      exclude: ['node_modules/', 'tests/'],
    },
  },
});
