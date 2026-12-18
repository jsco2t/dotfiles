---
name: unarchive-task
description: Remove a TaskNotes task's archived tag to restore ordinary listing visibility, preserving status and completion history.
---

# Unarchive task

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

Use `show` to inspect the task even though normal listings may hide it.

```sh
tntk "<task_directory>" --format json unarchive "<task_ref>" --if-match "<revision>"
```

Pass the owner when required. This removes only the archived tag; completed tasks
stay completed and active claims remain. Use `reopen-task` only if reopening was also
requested. Return ID/path, status and restored visibility.
