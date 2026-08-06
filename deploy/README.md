# Deployment Runbook

Production target: `https://pharmacy.demo-task.com`

## Topology

| Piece | Where | Notes |
|---|---|---|
| App | PM2 process `pharmacy-assistant`, `127.0.0.1:3004` | `ecosystem.config.js` |
| Database | Docker container `pharmacy-db`, `127.0.0.1:5434` | volume `pharmacy_db_data` |
| Reverse proxy | nginx vhost `pharmacy` | `deploy/nginx-pharmacy.conf` |
| TLS | Let's Encrypt via certbot | webroot `/var/www/certbot` |
| Secrets | `.env.production` (chmod 600, gitignored) | never commit |

The app binds to localhost only; nginx is the sole public entry point.

## First-time setup

### 1. DNS

Point the subdomain at the server. An explicit record is required — a wildcard
`*` record on the zone will otherwise send traffic elsewhere.

```
Type: A    Name: pharmacy    Value: <server-ip>    TTL: 300
```

Verify before continuing, since certbot's HTTP-01 challenge depends on it:

```bash
dig +short A pharmacy.demo-task.com @1.1.1.1
```

### 2. Database

```bash
docker run -d --name pharmacy-db --restart unless-stopped \
  -e POSTGRES_USER=pharmacy_user \
  -e POSTGRES_PASSWORD='<generated>' \
  -e POSTGRES_DB=pharmacy \
  -p 127.0.0.1:5434:5432 \
  -v pharmacy_db_data:/var/lib/postgresql/data \
  postgres:16-alpine
```

Schema and seed data:

```bash
set -a; . ./.env.production; set +a
npx prisma db push
npx prisma db seed          # baseline: 10 medications

# Optional richer catalogue (163 medications, 45 symptoms, 26 interactions).
# The raw SQL relies on database-side id defaults, which Prisma does not create:
for t in medications symptoms drug_interactions symptom_medications; do
  docker exec pharmacy-db psql -U pharmacy_user -d pharmacy -c \
    "ALTER TABLE public.$t ALTER COLUMN id SET DEFAULT gen_random_uuid()::text;"
done

for f in scripts/data/00_add_constraints.sql \
         scripts/data/medications/*.sql \
         scripts/data/symptoms/*.sql \
         scripts/data/drug_interactions/*.sql \
         scripts/data/symptom_medications/*.sql; do
  docker exec -i pharmacy-db psql -U pharmacy_user -d pharmacy -v ON_ERROR_STOP=1 -q < "$f"
done
```

### 3. Secrets

Copy `.env.production.example` to `.env.production`, fill in every key, then
`chmod 600 .env.production`. Required:

- `ANTHROPIC_API_KEY` — chat. Without it `/api/chat` returns 500.
- `ELEVENLABS_API_KEY` — both STT (`scribe_v2`) and TTS. Without it `/voice` returns 500.
- `BREVO_API_KEY` + `BREVO_SENDER_EMAIL` — registration verification mail.
- `DATABASE_URL` / `DIRECT_URL` — from step 2.
- `NEXT_PUBLIC_APP_URL` — baked in at build time, so rebuild after changing it.

Note: `@deepgram/sdk` is an unused leftover dependency. No Deepgram key is needed.

### 4. Build and run

```bash
npm ci
set -a; . ./.env.production; set +a
npm run build
pm2 start ecosystem.config.js
pm2 save
```

### 5. nginx and TLS

```bash
sudo cp deploy/nginx-pharmacy.conf /etc/nginx/sites-available/pharmacy
sudo ln -sf /etc/nginx/sites-available/pharmacy /etc/nginx/sites-enabled/pharmacy

# certbot needs the vhost to parse, but the cert it references does not exist
# yet. Get the certificate first via the standalone-free webroot method:
sudo mkdir -p /var/www/certbot
sudo certbot certonly --webroot -w /var/www/certbot \
  -d pharmacy.demo-task.com --agree-tos -m <your-email> --non-interactive

sudo nginx -t && sudo systemctl reload nginx
```

If `nginx -t` fails because the certificate is missing, comment out the two
`ssl_certificate*` lines, reload, run certbot, then restore them and reload again.

Renewal is handled by the `certbot.timer` systemd unit; the HTTP vhost keeps
`/.well-known/acme-challenge/` reachable for it.

## Routine operations

```bash
pm2 logs pharmacy-assistant --lines 100   # tail logs

# After editing .env.production, pass the ecosystem file — `pm2 restart <name>
# --update-env` reuses the env captured at first start and silently keeps the
# old values.
pm2 restart ecosystem.config.js --update-env
pm2 reload pharmacy-assistant             # zero-downtime reload

# Deploy a new revision
git pull && npm ci
set -a; . ./.env.production; set +a
npm run build && pm2 reload pharmacy-assistant
```

### Database backup

```bash
docker exec pharmacy-db pg_dump -U pharmacy_user pharmacy | gzip > backup-$(date +%F).sql.gz
```

## Known gaps

- The SQL interaction seeds reference 57 medication names that the medication
  seeds never create (e.g. `Aspirin 500mg`, `Ibuprofen 400mg`), so only 26 of
  ~154 interaction rows load. The pairs used by the UI's suggestion chips
  (Aspirin/Ibuprofen, Ibuprofen/Paracetamol) come from `prisma/seed.ts` and do
  load. Closing the gap means authoring the missing medication entries.
- `vitest.config.ts` includes `**/?(*.)+(spec|test).ts`, which sweeps the
  Playwright e2e specs into `npm test`; six files report as failed collections.
  The 18 real unit tests pass.
