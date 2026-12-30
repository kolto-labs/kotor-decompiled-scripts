# Search counter Worker

Counts which scripts people open in the Script Explorer so the front page can
show the most searched ones. It runs on Cloudflare Workers with a Durable Object
(SQLite) holding the counts.

Why it can't be trolled:

- A hit only counts if its path is in `data/paths.json` on the site, which is
  generated from the real catalog. Made-up names are rejected with 404.
- Each visitor counts once per script per day, and at most 200 scripts per day.
  Visitors are stored as a salted SHA-256 that changes daily, never the IP.
- Hits are only accepted from `ALLOWED_ORIGINS`. The client also drops any path
  the Worker returns that isn't in its own catalog.

## Deploy

```sh
cd worker
openssl rand -hex 16 | npx wrangler secret put SALT
npx wrangler deploy
```

Put the printed `*.workers.dev` URL in `site/config.js` as `popularEndpoint`.
Forks: change `SITE_URL` and `ALLOWED_ORIGINS` in `wrangler.toml` first.
