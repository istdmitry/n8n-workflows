# Manual Scripts & Procedures

This repository relies on explicit, manual procedures to ensure stability. **No automated scripts are provided.**

## Procedure: Export Workflow for Git

1.  **Open n8n UI**: Navigate to your workflow in the browser.
2.  **Clean Up**: Ensure nodes are aligned and unnecessary disabled nodes are removed.
3.  **Export**:
    *   Click the **Menu** (three dots) in the top right.
    *   Select **Download**.
    *   (Or click on the canvas background and press `Ctrl+S` / `Cmd+S` to download JSON).
4.  **Rename**: Rename the downloaded file according to the **Naming Convention** (see `../workflows/README.md`).
    *   *Example*: `transcription__webhook__process__v1.2.0.json`
5.  **Move**: Place the file into `workflows/exported/`.
6.  **Verify**:
    *   Check that no secrets/keys are hardcoded in string fields.
    *   Use `git diff` to see what changed (if updating an existing version).
7.  **Commit**:
    ```bash
    git add workflows/exported/
    git commit -m "Update workflow: transcription process to v1.2.0"
    ```
