---
name: change-task-status
description: Change an existing TaskNotes task to an explicitly requested configured status, requiring evidence for completion.
---

# Change task status

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `task_ref` | string | Yes | Stable task ID or collection-relative `.md` path. |
| `status` | nonempty string | Yes | Target value from the collection's configured statuses. |
| `evidence` | nonempty string | Required for a completed target | Result and verification to record. |

Accept the shared `dry_run`, `claimed_by`, and `if_match` mutation inputs.

## Workflow

Read the task and `config`; validate `status` against `status_values`. Present
valid values and ask for a corrected target when missing or invalid. Do not silently
map an ambiguous human status to a configured value.

For a target in `completed_statuses`, require evidence and update the exact requested
status together with an Outcome paragraph in one `edit` write. Preserve the current
body and pass it via `--description-file -`; retain an existing completion day.

For `active_status`, use [start-task](../start-task/SKILL.md) so ownership is explicit.
For other statuses:

```sh
tntk "<task_directory>" --format json edit "<task_ref>" --set 'status="<status>"' --if-match "<revision>"
```

Encode the actual status safely as JSON. Observe recurrence restrictions. Report the
old/new status and completion-date or claim changes. Cancellation does not imply
successful completion; use `close-task` to record a cancellation reason too.
