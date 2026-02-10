ARG CADDY_VERSION=2.8.4
ARG CADDY_DOCKER_PROXY_VERSION=v2.8.11

FROM caddy:${CADDY_VERSION}-builder AS builder
ARG CADDY_DOCKER_PROXY_VERSION
RUN xcaddy build \
    --with github.com/lucaslorentz/caddy-docker-proxy/v2=${CADDY_DOCKER_PROXY_VERSION} \
    --with github.com/caddy-dns/cloudflare

FROM caddy:${CADDY_VERSION}
ENV XDG_CONFIG_HOME=/config \
    XDG_DATA_HOME=/data
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
EXPOSE 80 443 2019
ENTRYPOINT ["caddy"]
CMD ["docker-proxy"]
