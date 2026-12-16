FROM ghcr.io/gear-foundation/vara-staking-dashboard:vara-staking-dashboard-2026.06.01_17.17_main_2ba7374@sha256:64bea13e92721bca4ff83c48c096cb2083a0dbafaaf00ae797eb6c3a3e205782 AS build

FROM ghcr.io/nginx/nginx-unprivileged:1.31.11-alpine-slim@sha256:9a8911e851d2d43483d4972312b9b46da6f05afb5ac5d28e77ddcf0710d829dc

COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY --from=build /usr/share/nginx/html /usr/share/nginx/html

EXPOSE 8080
