---
name: add-task-note
description: Append progress, outcome or blocker context to a TaskNotes task while preserving its existing description and status.
---

# Add task note

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `task_ref` | string | Yes | Stable task ID or collection-relative `.md` path. |
| `message` | nonempty string | Yes | Human-readable context to append. |
| `section` | enum: `Progress`, `Outcome`, `Blockers` | No; `Progress` | Markdown section for the note. |

Accept the shared `dry_run`, `claimed_by`, and `if_match` mutation inputs.

## Workflow

Read the task before appending and preserve its full description.

```sh
tntk "<task_directory>" --format json note "<task_ref>" --message "<message>" --section "<section>" --if-match "<revision>"
```

Substitute `Progress` when section is omitted; pass ownership for claimed work.
The command appends without changing lifecycle state. An Outcome note alone does not
complete the task; a Blockers note does not automatically alter status. Return ID/path
and the section/message appended.
