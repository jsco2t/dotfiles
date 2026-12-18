---
name: update-task
description: Update selected fields or the description of an existing TaskNotes task while preserving unrelated metadata and human context.
---

# Update task

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `task_ref` | string | Yes | Stable task ID or collection-relative `.md` path. |
| `set` | object | Conditional; `{}` | Semantic field/value updates; structured values must be valid JSON. |
| `unset` | array of field names | Conditional; `[]` | Remove optional fields explicitly. |
| `description` | nonempty Markdown string | Conditional; omitted | Explicit whole-body replacement. |
| `evidence` | nonempty string | Required if setting a completed status | Result and verification to retain in the body. |

Accept the shared `dry_run`, `claimed_by`, and `if_match` mutation inputs.

## Workflow

Require at least one nonempty `set`, nonempty `unset`, or `description`; otherwise
ask which changes to make. Read the full task and settings. Reject conflicting set/unset
entries. IDs stay stable. Use `release-task` and `start-task` for ownership changes
rather than manually editing `claimedBy` or `claimedAt`.

```sh
tntk "<task_directory>" --format json edit "<task_ref>" --set priority=high --if-match "<revision>"
```

Add repeated `--set FIELD=JSON` and `--unset FIELD` only for requested changes.
A supplied `description` maps to `--description-file -`, explicitly replacing the whole
body. Read the old body first and preserve unrelated human context unless its removal
was requested. Use `add-task-note` for appended context.

If `set.status` is completed according to config, require `evidence` and include it
under Outcome in the same body replacement/write. Without a supplied description,
append evidence to the current body. Observe recurrence restrictions for any lifecycle
change. Report the fields/body changed.
