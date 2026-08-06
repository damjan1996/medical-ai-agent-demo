/**
 * PM2 process definition for the production deployment.
 *
 * Secrets live in .env.production (chmod 600, gitignored) and are loaded into
 * the process environment by the wrapper below rather than being inlined here,
 * so this file stays safe to commit.
 */
const fs = require('fs');
const path = require('path');

function loadEnvFile(file) {
  const out = {};
  if (!fs.existsSync(file)) return out;
  for (const raw of fs.readFileSync(file, 'utf8').split('\n')) {
    const line = raw.trim();
    if (!line || line.startsWith('#')) continue;
    const eq = line.indexOf('=');
    if (eq === -1) continue;
    const key = line.slice(0, eq).trim();
    let value = line.slice(eq + 1).trim();
    // Strip one layer of surrounding quotes, as dotenv does.
    if (
      (value.startsWith('"') && value.endsWith('"')) ||
      (value.startsWith("'") && value.endsWith("'"))
    ) {
      value = value.slice(1, -1);
    }
    out[key] = value;
  }
  return out;
}

const env = loadEnvFile(path.join(__dirname, '.env.production'));

module.exports = {
  apps: [
    {
      name: 'pharmacy-assistant',
      cwd: __dirname,
      script: 'node_modules/next/dist/bin/next',
      args: 'start -p 3004',
      instances: 1,
      exec_mode: 'fork',
      autorestart: true,
      max_restarts: 10,
      max_memory_restart: '600M',
      env: { ...env, NODE_ENV: 'production', PORT: '3004' },
      error_file: 'logs/pm2-error.log',
      out_file: 'logs/pm2-out.log',
      merge_logs: true,
      time: true,
    },
  ],
};
