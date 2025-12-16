# Workflow Versioning

This directory is the **Source of Truth** for the logic of your automation layer.

## 1. Naming Convention
All exported workflows MUST follow this strict naming pattern:

`<domain>__<trigger>__<action>__v<major>.<minor>.<patch>.json`

| Part | Description | Example |
| :--- | :--- | :--- |
| **Domain** | The primary business domain | `transcription`, `crm`, `billing` |
| **Trigger** | What starts the workflow | `telegram`, `webhook`, `cron` |
| **Action** | What the workflow does | `process_audio`, `sync_contact` |
| **Version** | Semantic Versioning | `v1.0.0` |

### Examples
- `transcription__telegram__submit_audio__v1.0.0.json`
- `media__webhook__optimize_video__v2.1.3.json`

## 2. Versioning Strategy
- **v1.0.0**: Initial Release.
- **v1.0.1 (Patch)**: Minor logic fixes, no node changes.
- **v1.1.0 (Minor)**: Adding new nodes or functionality; backward compatible.
- **v2.0.0 (Major)**: Breaking changes (e.g., changing webhook path or input data structure).

## 3. Rules
1.  **One Workflow = One File**. Never bundle multiple workflows.
2.  **No Credentials**. Ensure credentials are NOT selected when exporting JSON.
3.  **Manual Edits Forbidden**. Do not edit the JSON manually. Always make changes in n8n UI, then export.
