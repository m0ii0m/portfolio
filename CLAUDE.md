# CLAUDE.md

Personal portfolio of Ludovic, served at https://moiiom.fr. Single static page built with Astro.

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
- `src/styles/global.css`: Tailwind layers and IBM Plex font imports. Theme colors (`paper`, `ink`, `muted`, `rule`, `accent`) are in `tailwind.config.mjs`.
- `@astrojs/react` is configured but no component is hydrated (no `client:*` directive): the output is plain HTML/CSS.
- `Dockerfile`: multi-stage, Node build then `nginxinc/nginx-unprivileged` serving `dist/` on port **8080** (non-root).
- `docker-compose.yml` (local) and `docker-compose.prod.yml` (server, Traefik on `moiiom.fr`) are twins: change both together.
- `.github/workflows/ci.yml`: PR title check, `npm run check` + `npm run build`, then the image build via the shared `m0ii0m/.github` `docker-image.yml` (pushed only from `main`). Merging to `main` deploys.

## Gotchas

- Everything written in the repo (code comments, config comments, README, this file, commits, PR titles) is in English. Only the text displayed to visitors on the site is in French. Conventional Commits, squash merge only.
- `package.json` has an `overrides` entry forcing `@emnapi/runtime` to `2.0.0-beta.3` under `@astrojs/astro2tsx`: without it, npm dedupes it to the hoisted 1.x and `astro check` fails with `convertToTsx is not a function`. Remove it once `@astrojs/language-server` / `astro2tsx` resolve this upstream.
- Changing the container port means updating `EXPOSE`, both compose files and the Traefik `loadbalancer.server.port` label, then copying the prod compose to the server.
