# litestream v0.5.17-scratch
FROM litestream/litestream@sha256:1d27972093a7f6c0f2ca2f0af051b22520f8dcc7322cc84014776a3d0cdb9575 AS litestream

# v1.37.5
FROM ghcr.io/dani-garcia/vaultwarden@sha256:56a42f2a8c00a9cdc4ba9e4bcbbe752799d2fa602544b380aa487ca1013ff950

COPY --from=litestream /usr/local/bin/litestream /usr/local/bin/litestream

# Let Litestream supervise Vaultwarden's own startup script
ENTRYPOINT ["litestream", "replicate"]