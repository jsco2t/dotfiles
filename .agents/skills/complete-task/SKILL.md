---
name: complete-task
description: Record a TaskNotes task as successfully completed with supplied result and verification evidence. Prompt for missing evidence.
---

# Complete task

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `task_ref` | string | Yes | Stable task ID or collection-relative `.md` path. |
| `evidence` | nonempty string | Yes | Outcome and verification supporting completion. |
| `on` | calendar date | No; local day, preserving an existing completion date | Completion day in YYYY-MM-DD form. |

Accept the shared `dry_run`, `claimed_by`, and `if_match` mutation inputs.

## Workflow

Read the full task and acceptance criteria. Require concrete result/verification
evidence, asking if missing. A supplied human completion report can be recorded
without redoing the work; identify it as user-reported when appropriate. If asked
to deliver the task too, verify it before claiming your own completion.

```sh
tntk "<task_directory>" --format json complete "<task_ref>" --message "<evidence>" --if-match "<revision>"
```

Add `--on` when supplied and pass the owner for claimed work. The command uses a
configured completed status, records completion day and Outcome, and clears ownership.
Preserve equivalent repeated completion evidence. Report unsupported recurrence without
completing the series. Return completion status/date and recorded evidence.
