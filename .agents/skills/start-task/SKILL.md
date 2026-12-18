---
name: start-task
description: Move one TaskNotes backlog task into its configured active status and claim it for a session. Does not execute the task.
---

# Start task

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `task_ref` | string | Yes | Stable task ID or collection-relative `.md` path. |
| `claimed_by` | nonempty string | No for unclaimed work; current session ID or one generated UUID | Owner reused for subsequent mutations; existing claims require the actual owner. |

Accept the shared `dry_run`, `claimed_by`, and `if_match` mutation inputs.

## Workflow

Read the full task and settings. Accept unfinished backlog or already-active work
according to the toolkit's transition rules. Do not take another owner's claim. If
this session cannot establish ownership of an existing claim, follow the shared
missing-owner/recovery rule instead of generating an identity to bypass it.

For unclaimed work, reuse the host session/run ID or generate a UUID once when
`claimed_by` is absent. Pass it explicitly:

```sh
tntk "<task_directory>" --format json start "<task_ref>" --claimed-by "<session-id>" --if-match "<revision>"
```

This atomically records active status, owner and claim time. Return ID, status, owner
and revision for resumption. Honour the shared recurrence lifecycle limit even if the
command accepts a series. This helper records starting work; implementing the task
requires an accompanying user request.
