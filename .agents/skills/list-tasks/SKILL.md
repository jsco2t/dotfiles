---
name: list-tasks
description: List TaskNotes tasks in a supplied directory, optionally filtering by project, status, text or owning session. Read-only.
---

# List tasks

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `project`, `status`, `repository`, `work_type`, `claimed_by`, `query` | strings | No; omitted | Exact metadata filters; query searches title/body. |
| `include_archived` | boolean | No; `false` | Include archived notes. |
| `limit` | positive integer | No; all matches | Maximum results. |

## Workflow

```sh
tntk "<task_directory>" --format json list
```

Map supplied inputs to `--project`, `--status`, `--repository`, `--work-type`,
`--claimed-by`, `--search`, `--include-archived`, and `--limit`. Omit unset flags.
Filters combine with AND. Without a status filter, completed and cancelled tasks are
included; archived notes require `include_archived=true`. Listing is alphabetical by
title, not execution priority. Return a concise table of IDs, titles, statuses,
projects and paths. State any applied limit rather than calling a limited result
the entire collection.
