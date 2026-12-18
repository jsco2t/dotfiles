---
name: release-task
description: Release a TaskNotes session claim and return unfinished work to the backlog, including explicitly authorized abandoned-run recovery.
---

# Release task

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `task_ref` | string | Yes | Stable task ID or collection-relative `.md` path. |
| `claimed_by` | nonempty string | Required unless explicitly recovering with force | Owning session/run ID. |
| `force` | boolean | No; `false` | Deliberate abandoned-run recovery; inspect current task/workspace first. |

Accept the shared `dry_run`, `claimed_by`, and `if_match` mutation inputs.

## Workflow

Read the task and revision. For normal release, require the supplied owner or the
known owning identity of this session:

```sh
tntk "<task_directory>" --format json release "<task_ref>" --claimed-by "<owner-id>" --if-match "<revision>"
```

For explicitly requested abandoned-run recovery (`force=true`), inspect saved progress
and relevant workspace state before adding `--force`, always using the inspected
revision. If abandonment cannot be established and recovery intent is unclear, ask;
age alone does not release ownership. Honour prior recovery authorization without
another approval exchange. Force supports only release, not unrelated edits. Apply
the shared recurrence lifecycle restriction.

Release clears ownership and returns unfinished work to the backlog; completed work
stays completed. Return prior/new status, cleared claim and remaining blockers.
This does not undo changes already made in a code workspace.
