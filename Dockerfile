# Stage 1: Build the Astro project
FROM node:lts-alpine AS node-builder
WORKDIR /app

# Copia primero los manifiestos para aprovechar la caché de Docker.
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN npm install -g pnpm@10.8.0
RUN pnpm install --frozen-lockfile

COPY . .
RUN pnpm run build


# Stage 2: Serve the static files with Nginx
FROM nginx:alpine
COPY --from=node-builder /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
