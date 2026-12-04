FROM cgr.dev/chainguard/static@sha256:218b3cb8fca3cd3a092905bf31228eaa4f1f9e5c3034ebfb3939e2661b2fec44 AS external-dns-cloudns-webhook
ARG TARGETARCH
USER 20000:20000
ADD --chmod=555 build/bin/external-dns-cloudns-webhook-$TARGETARCH /opt/external-dns-cloudns-webhook/app

ENTRYPOINT ["/opt/external-dns-cloudns-webhook/app"]
