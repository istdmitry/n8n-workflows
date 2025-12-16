# Disaster Recovery Guide

Use this guide to restore the n8n automation layer from a **total failure** (e.g., accidental deletion of Railway service or database).

## Prerequisites
- Access to this Git Repository.
- Access to Railway Project.
- The **N8N_ENCRYPTION_KEY** (Saved in your password manager/secrets vault).
- All external API Credentials (API Keys for Transcription Service, Telegram, etc.).

## Recovery Steps

### 1. Infrastructure Setup
1.  **Deploy n8n**: Redeploy this repository to Railway.
2.  **Set Environment Variables**:
    *   `N8N_ENCRYPTION_KEY` (**CRITICAL**: Must match the original key if you are restoring an existing DB. If starting fresh, set a new one).
    *   `N8N_PORT`, `WEBHOOK_URL`, etc.
3.  **Wait for Boot**: Ensure n8n is running and accessible via browser.

### 2. Credential Restoration
*Credentials are NOT stored in Git. You must recreate them manually.*

1.  Log in to the new n8n instance.
2.  Go to **Credentials**.
3.  Manually creating each credential required by your workflows (e.g., `Telegram Bot Api`, `Header Auth`).

### 3. Workflow Import
1.  Navigate to `workflows/exported/` in this repository.
2.  For each JSON file:
    *   Open the file content.
    *   In n8n UI, go to **Workflows**.
    *   Select **Import from File** (or copy-paste JSON).
    *   Save and **Activate** the workflow.

## Failure Modes

### "My credentials are missing"
- **Cause**: Standard behavior. Credentials are not in git.
- **Fix**: Re-add them manually in the UI.

### "Workflows are failing to decrypt data"
- **Cause**: The `N8N_ENCRYPTION_KEY` is different from the one used when the data was saved.
- **Fix**: You must use the EXACT same key. strictly manage this secret.
