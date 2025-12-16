# Credentials

**SECURITY WARNING**: Never commit credentials, API keys, or secrets to this repository.

## Management Policy

1.  **Storage**: All credentials are stored securely within the n8n database in Railway.
2.  **Encryption**: The database content is encrypted using the `N8N_ENCRYPTION_KEY` environment variable.
3.  **Backup**: Losing the `N8N_ENCRYPTION_KEY` means losing access to all stored credentials.

## Adding Credentials
Credentials must be added manually via the n8n UI:
`Credentials` -> `Add Credential` -> Select Type (e.g., Telegram API, AWS S3).
