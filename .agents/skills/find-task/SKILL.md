---
name: find-task
description: Find TaskNotes tasks by an ID, file path or text search, with optional collection filters. Read-only.
---

# Find task

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `task_ref` | string | Conditional; omitted | Stable ID or collection-relative `.md` path for one full record. |
| `query` | nonempty string | Conditional; omitted | Case-insensitive substring in title and full description. |
| `project`, `status`, `repository`, `work_type`, `claimed_by` | strings | No; omitted | Exact filters for query mode. |
| `include_archived` | boolean | No; `false` | Include archived tasks in query searches. |
| `limit` | positive integer | No; all matches | Maximum query results. |

## Workflow

Require exactly one of `task_ref` or `query`. Ask for a missing selector; clarify
which lookup to perform if both are supplied.

```sh
tntk "<task_directory>" --format json show "<task_ref>"
tntk "<task_directory>" --format json list --search "<query>"
```

Use `show` for a reference, or `list --search` for a query with supplied filters
mapped to corresponding hyphenated CLI flags. Filters combine with AND. Search is a
literal substring, not a regex or semantic index. A direct `show` includes an archived
task; filters apply only in query mode. Resolve contradictory mode/filter inputs.
Return matching IDs, titles, paths, statuses and relevant context. Report no matches
without broadening silently. Do not start or mutate matches.
