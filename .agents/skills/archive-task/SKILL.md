---
name: archive-task
description: Hide one TaskNotes task from ordinary listings by adding its archived tag while keeping the file and status.
---

# Archive task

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

Read the task first and pass the owner when required.

```sh
tntk "<task_directory>" --format json archive "<task_ref>" --if-match "<revision>"
```

Archive only changes the archived tag; it does not complete, cancel or delete work,
and an active claim remains. Return ID/path, status, archived state and any retained
owner. The task remains available via `show` and `list --include-archived`.
