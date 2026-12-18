---
name: remove-task
description: Delete one explicitly selected TaskNotes Markdown task file, retaining attachments and checking references and ownership.
---

# Remove task

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `task_ref` | string | Yes | Stable task ID or collection-relative `.md` path. |
| `force` | boolean | No; `false` | Explicitly delete despite other tasks depending on this one. |

Accept the shared `dry_run`, `claimed_by`, and `if_match` mutation inputs.

## Workflow

Read the selected task and verify its identity. An explicit deletion request supplies
intent; use `--yes` without asking for redundant approval:

```sh
tntk "<task_directory>" --format json delete "<task_ref>" --yes --if-match "<revision>"
```

Use global `--dry-run` for a requested preview. Add `--force` only for explicit
`force=true` or equivalent prior authorization covering dependent tasks. If refused
as `referenced_task`, report the dependency issue; do not force automatically.
Force deletion cannot bypass another owner's claim. Only this note is removed;
attachments remain. Do not turn search/project requests into implicit bulk deletion.
Return the removed ID/path or clearly label a preview.
