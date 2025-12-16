# n8n Automation Layer

This repository contains the configuration and workflow backups for the **Production** n8n instance running on Railway.

**Role**: Workflow Orchestrator.
**Integration**: Connects to services (e.g., Transcription Service) vIa HTTP Webhooks.

## Architecture (Railway Only)
- **Deployment**: Single Docker container.
- **State**: Persisted via PostgreSQL (Railway Service).
- **Security**: Strict isolation. No code sharing with other repos.

## Setup Instructions

### 1. Railway Project Setup
1.  Create a new Service in Railway -> **GitHub Repo**.
2.  Select this repository `n8n-workflows`.
3.  Add a **PostgreSQL** service to the project.

### 2. Environment Configuration
See `env/env.example`.
You **MUST** set `N8N_ENCRYPTION_KEY` immediately.

### 3. Integration with Backend
n8n communicates with your backend via standard HTTP nodes:
- **Trigger**: Webhook node (e.g. `POST /webhook/video-uploaded`).
- **Action**: HTTP Request node (e.g. `POST https://api.transcription.com/v1/process`).

## Deployment
Pushing to `main` branch triggers a redeploy on Railway.

## Git Versioning Strategy
- **Credentials**: NEVER committed. Managed in UI.
- **Nodes**: Standard nodes only. Custom nodes require Dockerfile edits.

## Workflow Versioning & Recovery

> **Important**: Git is the **BACKUP** of your workflow logic. It is **NOT** the runtime state.

### What is backed up?
- ✅ Workflow Logic (Nodes, Connections, Settings) via JSON exports in `workflows/exported/`.
- ✅ Infrastructure Configuration (Dockerfile, Env template).

### What is NOT backed up?
- ❌ **Credentials**: Must be manually re-entered in n8n UI after recovery.
- ❌ **Execution History**: Logs of past runs are stored in the Railway PostgreSQL database, not git.
- ❌ **Active Status**: You must manually "Activate" workflows after importing them.

See [docs/recovery.md](docs/recovery.md) for full restoration procedures.

