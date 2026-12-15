FROM oven/bun:1@sha256:3aa040e5445efa09d75bb428a64ba50db13e2b3ac9b6b0c7f145615f62b2ee18 AS builder

WORKDIR /app
COPY . .

RUN bun install && \
    bun run build

FROM ghcr.io/static-web-server/static-web-server:2@sha256:9816c7236b4ff2b591f0866870943efd56887803bf6fd4e7d7195790933b58d9 AS prod

ENV \
    SERVER_COMPRESSION_LEVEL=fastest \
    SERVER_COMPRESSION=true \
    SERVER_EXPERIMENTAL_METRICS=true \
    SERVER_FALLBACK_PAGE=index.html \
    SERVER_HEALTH=true \
    SERVER_LOG_FORWARDED_FOR=true \
    SERVER_LOG_LEVEL=info \
    SERVER_LOG_REMOTE_ADDRESS=true \
    SERVER_PORT=8080 \
    SERVER_REDIRECT_TRAILING_SLASH=false

COPY --from=builder /app/dist /public
