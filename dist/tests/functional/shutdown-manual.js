import { spawn } from 'node:child_process';
import path from 'node:path';
const entryPoint = path.join(process.cwd(), 'src/infrastructure/web/server.ts');
const child = spawn('npx', ['tsx', entryPoint], {
    env: {
        ...process.env,
        NODE_ENV: 'test',
        PORT: '3001',
        DATABASE_URL: 'postgresql://user:pass@localhost:5432/db',
        JWT_SECRET: 'supersecret-placeholder-at-least-32-chars-long',
        LOG_LEVEL: 'info',
    },
});
child.stdout?.on('data', (data) => {
    const output = data.toString();
    process.stdout.write('CHILD STDOUT: ' + output);
    if (output.includes('Server ready')) {
        console.log('SENDING SIGTERM TO CHILD ' + child.pid);
        child.kill('SIGTERM');
    }
});
child.stderr?.on('data', (data) => {
    process.stderr.write('CHILD STDERR: ' + data.toString());
});
child.on('close', (code, signal) => {
    console.log(`CHILD EXITED WITH CODE ${code} AND SIGNAL ${signal}`);
    process.exit(code || 0);
});
//# sourceMappingURL=shutdown-manual.js.map