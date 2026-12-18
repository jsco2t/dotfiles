---
name: reopen-task
description: Restore a completed or cancelled TaskNotes task to the configured unfinished backlog, clearing completion metadata.
---

# Reopen task

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `task_ref` | string | Yes | Stable task ID or collection-relative `.md` path. |

Accept the shared `dry_run`, `claimed_by`, and `if_match` mutation inputs.

## Workflow

Read the task and config, then use the dedicated transition:

```sh
tntk "<task_directory>" --format json reopen "<task_ref>" --if-match "<revision>"
```

Forward the owner when required. Reopening sets the default status and clears completion
date and claim; description/evidence stays intact. It does not remove an archived tag.
If restored listing visibility is also requested, apply `unarchive-task` as a separate
explicit operation. Report the status and whether it remains archived. Refuse recurring
lifecycle changes.
