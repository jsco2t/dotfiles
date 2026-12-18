---
name: find-ready-tasks
description: Select a bounded number of ready TaskNotes tasks without claiming or executing them. Filter by project, repository or work type.
---

# Find ready tasks

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `limit` | positive integer | No; `1` | Number of ready records to return. |
| `project`, `repository`, `work_type` | strings | No; omitted | Exact readiness filters. |

## Workflow

```sh
tntk "<task_directory>" --format json next --limit 1
```

Substitute the supplied limit and add requested `--project`, `--repository`, and
`--work-type` filters. Use the toolkit's readiness result: claims, active/finished
statuses, archives, future scheduling, recurrence and unresolved dependencies affect
eligibility. Do not emulate readiness with a plain status filter. Return IDs, paths,
priority and enough description/context to choose work. Keep full records/revisions
for a subsequently requested start. No ready matches does not mean no tasks exist.
