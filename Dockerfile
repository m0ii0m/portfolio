# Stage 1: Build the Astro project
FROM node:24.22.3-alpine3.24 AS build

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build

# Stage 2: Serve the static build with unprivileged Nginx (listens on 8080)
FROM nginxinc/nginx-unprivileged:1.31.7-alpine3.24

COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 8080
