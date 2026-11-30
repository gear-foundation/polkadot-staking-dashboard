FROM ghcr.io/gear-foundation/vara-staking-dashboard:vara-staking-dashboard-2026.06.01_17.17_main_2ba7374@sha256:64bea13e92721bca4ff83c48c096cb2083a0dbafaaf00ae797eb6c3a3e205782 AS build

FROM ghcr.io/nginx/nginx-unprivileged:1.31.10-alpine-slim@sha256:fb5a2e7312fbeb24915eae41ed734b0ad0dcb1d58c25fd02087a09f548905c7c

COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY --from=build /usr/share/nginx/html /usr/share/nginx/html

EXPOSE 8080
