# CLAUDE.md

Personal portfolio of Ludovic, served at https://moiiom.fr. Single static page built with Astro 7 and Tailwind CSS 4.

## Commands

```bash
npm ci                    # install (lockfile is authoritative)
npm run dev               # Astro dev server
npm run check             # type-check (astro check), runs in CI
npm run build             # static build to dist/, runs in CI
docker compose up --build # production-like run on http://localhost:8080
```

## Architecture

- `src/pages/index.astro`: the whole site. Content lives in the frontmatter (`projects` array: `title`, `context`, `description`, `highlights`, `demo`, `repo`, `tags`); markup below it.
- `src/styles/global.css`: IBM Plex font imports, `@import 'tailwindcss'`, and the theme in `@theme` (colors `paper`, `ink`, `muted`, `rule`, `accent`; `--font-sans`, `--font-mono`). There is no `tailwind.config.*`: Tailwind 4 is wired through the `@tailwindcss/vite` plugin in `astro.config.mjs`.
- No UI framework and no client JS: the output is plain HTML/CSS.
- `Dockerfile`: multi-stage, Node build then `nginxinc/nginx-unprivileged` serving `dist/` on port **8080** (non-root).
- `docker-compose.yml` (local) and `docker-compose.prod.yml` (server, Traefik on `moiiom.fr`) are twins: change both together.
- `.github/workflows/ci.yml`: PR title check, `npm run check` + `npm run build`, then the image build via the shared `m0ii0m/.github` `docker-image.yml` (pushed only from `main`). Merging to `main` deploys.

## Gotchas

- Everything written in the repo (code comments, config comments, README, this file, commits, PR titles) is in English. Only the text displayed to visitors on the site is in French. Conventional Commits, squash merge only.
- `astro.config.mjs` sets `compressHTML: true`: Astro 7's default (`'jsx'`) drops the spaces between inline elements ("chez <a>IDM</a>" becomes "chezIDM"). Keep it unless every inline gap is written as `{' '}`.
- Tailwind 4 gives `leading-*` priority over the line height bundled in `text-*` (v3 let a later `md:text-5xl` override `leading-tight`). Set responsive line heights explicitly (`md:leading-none` on the `h1`).
- If `astro check` fails with `convertToTsx is not a function`, `@emnapi/runtime` 1.x got deduped under `@napi-rs/wasm-runtime` next to `@emnapi/core` 2.x: pin it with an `overrides` entry under `@astrojs/astro2tsx`.
- Changing the container port means updating `EXPOSE`, both compose files and the Traefik `loadbalancer.server.port` label, then copying the prod compose to the server.
