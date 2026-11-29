# SealLink Landing & Live Specification Bridge (`seallink-landing`)

Static landing page for **[SealLink](https://github.com/relux-works/seallink-spec)** (Sovereign Content-Addressed Namecoin-Anchored Overlay Protocol v1.0) paired with `axiloom-spec-sync` — an HMAC-verified out-of-process Bridge integration that queries Axiloom's `graph.snapshot` and `projects.export_config` APIs for project `seallink` (`proj_ynkqnj2zyzkh5xgblhrryxpoku`) and regenerates:

- `site/data/spec-graph.json` (interactive Live Specification Graph across `AXIOM-001`, `SPEC-001..007`, `PROF-001..003`, `REG-001`, `CONF-001`)
- `site/data/compiled-spec.md` (collapsible Full Compiled Specification Document)
- `site/data/config-example.json` (sanitized Live Config-as-Code Explorer)

## Repositories

- **SealLink Specification & Conformance Suite (`seallink-spec`):** [https://github.com/relux-works/seallink-spec](https://github.com/relux-works/seallink-spec)
- **SealLink Landing (`seallink-landing`):** [https://github.com/relux-works/seallink-landing](https://github.com/relux-works/seallink-landing)

## Shared UI Toolkit & Local Serving

- `site/app.js`, `site/styles.css` and `site/webkit/*` (zero-build ES modules + `webkit.css`) are synced from [`relux-ui-webkit`](https://github.com/relux-works/relux-ui-webkit) by `axiloom-spec-sync` (`--sync-assets=true`, the default). Do not edit them here; change the toolkit and re-sync.
- `site/index.html` loads `./webkit/webkit.css` before `./styles.css` and loads `./app.js` as `<script type="module">`.
- `go.mod` resolves `github.com/relux-works/relux-ui-webkit` from the sibling checkout `../relux-ui-webkit`.
- `make docker-up` serves `./site` read-only at `http://127.0.0.1:8092` through a bind mount (`./site:/usr/share/nginx/html:ro`). On Colima the repository path must be listed under `mounts` in the VM profile (`~/.colima/<profile>/colima.yaml`); otherwise the container sees an empty directory and `/` returns 403.
