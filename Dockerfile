FROM alpine:3.20
RUN apk add --no-cache ca-certificates curl tar \
    && mkdir -p /tmp/resin \
    && curl -fsSL https://github.com/Resinat/Resin/releases/latest/download/resin-linux-amd64.tar.gz | tar -xz -C /tmp/resin \
    && find /tmp/resin -type f -name resin -exec install -m 0755 {} /usr/local/bin/resin \; \
    && test -x /usr/local/bin/resin \
    && rm -rf /tmp/resin
ENV RESIN_LISTEN_ADDRESS=0.0.0.0 RESIN_PORT=2260
EXPOSE 2260
CMD ["resin"]
