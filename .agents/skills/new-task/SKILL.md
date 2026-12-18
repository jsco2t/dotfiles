---
name: new-task
description: Create a TaskNotes Markdown task in an explicitly supplied task notes directory. Prompt for missing directory, title or description.
---

# New task

Read [the shared helper contract](../tasknotes-toolkit/references/helper-workflows.md)
before operating. Ask interactively for missing required inputs and wait for answers.
Bind positional inputs in table order, with `task_directory` first; accept named inputs too.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first parameter | Folder containing TaskNotes Markdown files. |
| `title` | nonempty string | Yes | Human-readable task title. |
| `description` | Markdown string | Yes | Intended result, context and acceptance/verification appropriate to the task. |
| `projects`, `contexts`, `tags` | arrays of strings | No; omitted | Project names/wikilinks and grouping; retain task identification. |
| `priority`, `due`, `scheduled` | strings | No; collection defaults/no dates | Configured priority; calendar dates or timezone-qualified datetimes. |
| `estimate` | nonnegative integer | No; omitted | Estimated minutes. |
| `repository`, `working_directory`, `work_type` | strings | No; omitted | Code repository identifier, relative POSIX directory, and bug/feature/docs/research/maintenance. |
| `source_refs` | array of strings | No; omitted | Originating references. |
| `set` | object | No; `{}` | Additional semantic fields, excluding ID, ownership, status, title and description. |
| `dry_run` | boolean | No; `false` | Validate/preview without writing. |

## Workflow

Inspect collection settings. Use `projects` when useful to match existing spelling
without requiring project membership. Use the supplied title and description; ask for
missing required values even if you could draft them. Refine prose within the supplied
intent, leading with the intended result and why it matters.

```sh
tntk "<task_directory>" --format json create "<title>" --description-file -
```

Send the description via stdin. Map arrays to repeated `--project`, `--context`,
`--tag`, and `--source-ref` flags. Use `--priority`, `--due`, `--scheduled`,
`--estimate`, `--repository`, `--working-directory`, and `--work-type` as supplied.
Encode additional fields with repeated `--set FIELD=JSON`. Resolve contradictory
dedicated and `set` inputs before writing. Keep the configured default backlog status.

For previews add global `--dry-run`. Creation has no existing revision or owner;
use `start-task` afterward if also requested. Return the new ID/path or label the preview.
