---
name: list-tasknote-projects
description: List existing project references and task counts from a TaskNotes directory. Use for task note projects rather than project documentation workspaces.
---

# List task note projects

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `include_archived` | boolean | No; `false` | Include project membership from archived tasks. |

## Workflow

```sh
tntk "<task_directory>" --format json projects
```

Add `--include-archived` only when requested. Return `project` and `task_count` columns.
Names follow `list --project` normalization: plain names and wikilinks to the same
target combine, including aliases/fragments. Count a task once per project.

These are references on identified task notes, including completed and cancelled tasks,
not a separate project registry or an inventory of folders. Unreferenced project documents
cannot appear; tasks without membership add no project. State the archived scope and
report an empty result clearly. This helper is read-only.
