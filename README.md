# portfolio

My developer portfolio: a static page presenting my background and my projects, with links to their demo and source code.

Live: https://moiiom.fr

Stack: [Astro](https://astro.build) 7 (static site), Tailwind CSS 4, IBM Plex fonts. In production, the build is served by Nginx (`nginx-unprivileged` image).

## Run locally

With Docker, as in production:

```bash
docker compose up --build
```

The site is available at http://localhost:8080.

Without Docker, for development (Node 26):

```bash
npm ci
npm run dev       # Astro dev server with hot reload
```

## Commands

| Command | Purpose |
|---|---|
| `npm run dev` | Development server |
| `npm run check` | Type-check (`astro check`) |
| `npm run build` | Static build to `dist/` |
| `npm run preview` | Serve the build locally |

## Configuration

No environment variables: the site is fully static. The listed projects are edited in the `projects` array at the top of `src/pages/index.astro`.

## Deployment

Every merge to `main` runs the CI, builds the `m0ii0m69/portfolio` image and pushes it to Docker Hub. The server pulls it within 5 minutes (`docker-compose.prod.yml`, behind Traefik).
