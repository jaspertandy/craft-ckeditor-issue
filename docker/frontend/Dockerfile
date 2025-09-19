FROM node:20-slim AS setup

RUN corepack enable pnpm

WORKDIR /app

VOLUME ["/app/web/dist"]

COPY ./package.jso* ./pnpm-lock.yaml ./vite.config.js ./postcss.config.cjs ./
COPY ./web ./web
COPY ./src ./src

FROM setup AS dev
COPY ./vite.config.dev.js ./
RUN pnpm install
EXPOSE 5173
CMD ["pnpm", "dev"]

FROM setup AS prod
RUN pnpm install --prod --frozen-lockfile
CMD ["pnpm", "build"]
