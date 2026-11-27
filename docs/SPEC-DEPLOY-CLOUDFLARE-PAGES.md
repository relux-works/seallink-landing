# SPEC-LANDING-3: Cloudflare Pages Deployment & Edge Auto-Sync

- **Status:** Accepted
- **Repository:** `relux-works/axiloom-landing`
- **Grounded on:** `SPEC-LANDING-1` (`SPEC-261126-x9ncxp`), `SPEC-LANDING-2` (`SPEC-261126-a1mtsc`)

## 1. Architecture Fit

The landing site under `site/` is 100% static (HTML + CSS + vanilla JS + pre-generated JSON payloads in `site/data/`). It requires no Node toolchain, no bundler, and no origin server, making it deployable directly to **Cloudflare Pages** with zero build overhead.

```
Axiloom (proposals.accept)
  └─ HMAC-SHA256 POST /emit ──▶ axiloom-spec-sync
        ├─ site/data/spec-graph.json
        └─ site/data/config-example.json
              └─ git commit -S && git push origin main
                    └─ Cloudflare Pages auto-deploy (global edge, ~10s)
```

## 2. Option A — Git-Connected Deployment (Recommended)

1. Open **Cloudflare Dashboard → Workers & Pages → Create → Pages → Connect to Git**.
2. Authorize GitHub for organization `relux-works` and select **`relux-works/axiloom-landing`** (private repositories are supported on the Free plan).
3. Configure build settings:
   - **Production branch:** `main`
   - **Framework preset:** `None`
   - **Build command:** *(leave empty)*
   - **Build output directory:** `site`
   - **Root directory:** `/`
4. Click **Save and Deploy**. Cloudflare publishes the site to `https://axiloom-landing.pages.dev` and automatically creates preview URLs for every PR/branch.

## 3. Option B — Direct CLI Deployment (`wrangler`)

For manual or CI-driven releases (e.g., triggered by the `repo="axiloom-landing"` release train):

```bash
# One-time auth
npx wrangler login

# Create project once (if not Git-connected)
npx wrangler pages project create axiloom-landing --production-branch main

# Deploy static output directly to edge
npx wrangler pages deploy site --project-name axiloom-landing
```

## 4. Cache & Headers (`site/_headers`)

Cloudflare Pages natively enforces `site/_headers` at the edge so synced JSON snapshots are never served stale:

```text
/data/spec-graph.json
  Cache-Control: no-cache, must-revalidate
  Content-Type: application/json; charset=utf-8

/data/config-example.json
  Cache-Control: no-cache, must-revalidate
  Content-Type: application/json; charset=utf-8
```

## 5. Custom Domain & TLS

1. In Cloudflare Pages project → **Custom domains → Set up a custom domain** (e.g. `axiloom.dev` or `axiloom.relux.works`).
2. Add the CNAME record pointing to `axiloom-landing.pages.dev` (auto-created when the DNS zone is on Cloudflare).
3. Enforce **Always Use HTTPS** and **Automatic HTTPS Rewrites**.

## 6. Sync Modes in Production

- **Mode 1 — GitOps (Default, Zero Infra):** `axiloom-spec-sync` updates `site/data/spec-graph.json` and `site/data/config-example.json`; committing & pushing to `main` (under the `axiloom-landing` release train) triggers Cloudflare Pages edge redeploy automatically.
- **Mode 2 — Sub-Second Live Sync (Optional Future Upgrade):** Upload both JSON files from `axiloom-spec-sync` directly to **Cloudflare R2** (or KV) and serve `/data/*.json` via a Pages Function (`functions/data/[file].js`) with fallback to static `site/data/*.json` — zero redeploy needed per spec revision.

## 7. Verification Checklist

- [ ] `GET https://<domain>/` returns `200 OK` and renders hero metrics aligned on a single baseline.
- [ ] `GET https://<domain>/data/spec-graph.json` returns `200 OK` with `Cache-Control: no-cache, must-revalidate` and valid `as_of_seq`.
- [ ] `GET https://<domain>/data/config-example.json` returns `200 OK` with all 5 tabs (`Hooks`, `Reactions`, `Project Guide`, `Schemas & Rules`, `Full JSON`) populated.
- [ ] Clicking any node in the interactive SVG graph highlights its upstream/downstream epistemic chain and linked work items.
