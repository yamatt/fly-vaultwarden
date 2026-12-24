# litestream v0.5.17-scratch
FROM litestream/litestream@sha256:0ba1cdbb2d0be8876e27b1e646dc031309b7e3928e0ed91503ebaa73ff7e2c5d AS litestream

# v1.37.5
FROM ghcr.io/dani-garcia/vaultwarden@sha256:56a42f2a8c00a9cdc4ba9e4bcbbe752799d2fa602544b380aa487ca1013ff950

COPY --from=litestream /usr/local/bin/litestream /usr/local/bin/litestream

# Let Litestream supervise Vaultwarden's own startup script
ENTRYPOINT ["litestream", "replicate"]