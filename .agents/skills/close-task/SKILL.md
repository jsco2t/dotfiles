---
name: close-task
description: Close a TaskNotes task with an explicit complete or cancel resolution. Retain the note and record completion evidence or a cancellation reason.
---

# Close task

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `task_ref` | string | Yes | Stable task ID or collection-relative `.md` path. |
| `resolution` | enum: `complete`, `cancel` | Yes | Whether the work succeeded or is being abandoned. |
| `message` | nonempty string | Yes | Completion result/verification, or cancellation reason. |
| `status` | configured status string | Required for cancel when no unambiguous `cancelled` status exists | Cancellation target; never completed, active or default backlog status. |
| `on` | calendar date | No; local day | Completion day; applies only to complete. |

Accept the shared `dry_run`, `claimed_by`, and `if_match` mutation inputs.

## Workflow

Ask for a missing resolution rather than assuming "close" means success or
cancellation. Read the task and config.

For `resolution=complete`, use [complete-task](../complete-task/SKILL.md), binding
`message` to `evidence` and forwarding directory, reference, date and mutation inputs.
Do not record abandoned or partially delivered work as successful completion.

For `resolution=cancel`, use supplied `status`, or `cancelled` only if configured and
distinct from completed, active and default statuses. Otherwise show valid choices and
ask which cancellation target to use. Do not add a status to config. Resolve contradictory
completion-date/status inputs in cancel mode; a `status` input applies only to cancel.

Preserve the description and append an Outcome paragraph with the cancellation reason.
Send the combined body via stdin and set status in the same write:

```sh
tntk "<task_directory>" --format json edit "<task_ref>" --set 'status="<cancellation-status>"' --description-file - --if-match "<revision>"
```

Cancellation clears completion metadata/claims, retains the note, and does not meet
the toolkit's completed-status dependency rule. Observe the shared recurrence guard.
Report the chosen resolution and status.
