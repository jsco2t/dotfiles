# Shared contract for task helper skills

Read this reference when using a task helper. These are agent skill inputs, not a new
CLI parser. Bind supplied positional arguments in the order in the helper's input table;
named inputs may be supplied as `name=value`, a JSON/YAML object, or clear natural language.
Rows grouping several optional names are named-only; do not infer a positional order
within such a row. Use named `query` for a text search instead of a positional task ID/path.
The first positional argument is always `task_directory`, the folder containing task
Markdown notes. `repository` metadata identifies a code repository and is a separate input.

For example:

```text
$new-task "/path/to/task notes" title="Repair the login link" description="Repair the broken login link so users can sign in. Verify its destination."
$update-task "/path/to/task notes" task_ref="Repair the login link.md" set={"priority":"high"}
$complete-task "/path/to/task notes" task_ref="TASK_ID" evidence="The link opens the sign-in page; the navigation checks pass."
$list-tasknote-projects "/path/to/task notes" include_archived=true
```

## Required input and interaction

- Each helper's table is its input contract. Accept values already explicitly supplied
  in the conversation or by a caller; do not ask for them again. Do not invent missing
  required values, choose a task for the user, or derive the collection from the current
  directory, a project name, a Git remote, or another collection.
- Before executing the operation, check all required inputs and conditional requirements.
  Blank required strings count as missing. Ask interactively for missing or materially
  ambiguous values, naming the fields and their expected types. Bundle missing fields
  into one concise question when practical. Use the host's interactive question tool if
  available; otherwise ask in chat. Wait for the answer before dependent operations.
- When the directory itself is missing, ask for it before accessing any collection.
  With a supplied directory, read-only inspection may establish valid status choices or
  clarify a supplied task reference while other required values are pending. Optional
  omissions use the documented defaults and do not trigger a questionnaire.
- Resolve relative directories against the invocation working directory and report the
  resolved path. Check that the folder exists. Only `new-task` may create a missing
  collection when the user explicitly requested creation there; otherwise ask for a
  corrected path. Never silently fall back to another folder.
- A `task_ref` is a stable ID or collection-relative `.md` path. If a user instead gives
  a title, use `list --search` with `--include-archived` for this identity lookup and
  resolve one exact, unique task.
  Ask the user to select an ID/path when several match; report no matches and request
  a corrected reference when none do. Never mutate a list of search results implicitly.

## Launcher and collection settings

Use the `tntk` launcher belonging to this dotfiles checkout when working in its source;
it is `.local/bin/tntk` three directories above the `tasknotes-toolkit` skill directory.
Run it as `python3 "<dotfiles-root>/.local/bin/tntk"`. After deployment, use a verified
`tntk` on PATH or `python3 "$HOME/.local/bin/tntk"`. Keep its adjacent package in place;
do not install anything or edit global settings to use a helper. Inspect `--help` if the
available launcher does not support a documented command.

In the helpers' command examples, `tntk` means this verified launcher. The task directory
comes first, followed by global flags, then the subcommand:

```sh
tntk "<task_directory>" --format json config
tntk "<task_directory>" --format json show "<task_ref>"
tntk "<task_directory>" --format json --dry-run edit "<task_ref>" --set priority=high --if-match "<revision>"
```

Inspect `config` before choosing lifecycle/status values. Use semantic field names, even
when the collection maps storage keys. Do not rewrite collection settings to accommodate
a request. Read [task-format.md](task-format.md) only when interpreting unfamiliar metadata,
YAML limitations, or mappings. Use the toolkit's local README or command help for additional
flags. Quote shell arguments, encode structured `--set` values as JSON, and pass user text
via safe argument arrays or stdin rather than interpolating it as shell code.

## Common mutation inputs and integrity

Existing-task mutation helpers also accept these named inputs. Creation accepts only
`dry_run` from this table because it has no current revision or owner.

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `dry_run` | boolean | No; `false` | Add global `--dry-run`; validate/preview without writes. |
| `claimed_by` | string | Required for a claimed task except explicit force release | Caller/session owner ID passed as `--claimed-by`. |
| `if_match` | string | No; current revision from `show` | Optional caller precondition; never replace a stale supplied revision silently. |

Read the full record with `show` before an existing-task mutation and preserve unrelated
fields, unknown YAML, attachments and body text. Pass the inspected revision using
`--if-match` on every write. If the caller supplied `if_match`, compare it with the read
revision and report a conflict if stale; do not weaken that precondition.

If `claimedBy` exists, use the caller's supplied owner identity or the known owning ID
of this session. Do not copy another run's owner from the task to impersonate it. Ask
for the missing owner or explicit abandoned-run recovery intent when needed. Ordinary
`start-task` creates a session ID if absent, as its contract specifies. Ownership does
not expire automatically. Only `release-task` supports explicit force recovery.

On revision conflicts, re-read and reconcile the requested delta. Retry only while that
delta remains unambiguous and authorized; repeated contention is a blocker to report.
Never force through a newer human edit. Multi-step operations must use each step's
returned revision; in dry runs there is no saved new revision to use for another write.
Report any partial update honestly.

Use dedicated lifecycle commands for their documented transitions. Completed status
edits set a completion date; other status changes clear it, and leaving the active
status clears claims. Require completion evidence even when completion is requested
through a generic update or status helper. A user-supplied result is evidence to record;
a bookkeeping request does not require performing the task again. If claiming to have
delivered the work yourself, verify the acceptance criteria first. Recurrence/occurrence
lifecycle operations are unsupported; report that limitation without editing away
recurrence metadata or bypassing the guard with a generic field change.

Helpers manage task notes. Starting a task changes its status/claim; it does not itself
authorize implementing its contents, publishing, or changing another repository. Use
the toolkit entrypoint's bounded delivery workflow when the user also requests execution.
An explicit request to remove a selected note supplies deletion intent; do not add a
second approval step. Referenced-task force deletion and abandoned-claim recovery need
explicit user intent for those consequences, which may already be in the request.

## Result

Return the collection path, task ID/path and relevant changes, or a concise read-only
result list with IDs/paths. Label previews clearly. Distinguish no matches, missing input,
conflicts and validation failures. Do not report a mutation as successful unless the CLI
succeeded; retained attachments and unsupported operations should be clear when relevant.
