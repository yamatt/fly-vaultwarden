# Vaultwarden on Fly.io

Run Vaultwarden for peanuts in fly.io

## Setup

Note that when you deploy this you will need to enable signups in the `fly.toml` so you can create your account, then disable it after.

### Secrets

Litestream continuously replicates `db.sqlite3` to Backblaze B2 (S3-compatible). Set these with `fly secrets set`:

- `B2_BUCKET_NAME` the B2 bucket to replicate into
- `B2_ENDPOINT` the B2 S3-compatible endpoint
- `LITESTREAM_B2_ACCESS_KEY_ID` the B2 application key ID
- `LITESTREAM_B2_SECRET_ACCESS_KEY` the B2 application key
