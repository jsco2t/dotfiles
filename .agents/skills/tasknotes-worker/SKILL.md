---
name: tasknotes-worker
description: Resolve a TaskNotes backlog sequentially, running a separate simple-task-pipeline for each matching source task, updating its note, and committing its verified changes without AI attribution. Requires the source task folder and pipeline records parent folder; optional criteria narrow the default unstarted backlog selection. Supports resuming interrupted work.
---

# TaskNotes worker

Work matching source tasks one at a time until all are verified complete. Each source
task gets its own [simple-task-pipeline](../simple-task-pipeline/SKILL.md) run. Keep the
original TaskNotes note updated throughout; the pipeline's internal tasks track its
delivery steps and do not replace the source task. Commit each completed task's changes
before moving to the next task; those commits are automatically approved.

## Inputs

| Input | Type | Required/default | Meaning |
| --- | --- | --- | --- |
| `task_directory` | directory path | Yes; first positional input | Folder containing the source TaskNotes tasks. |
| `pipeline_directory` | directory path | Yes; second positional input | Parent folder in which each pipeline creates its own run directory, plan, and internal task files. |
| `selection` | criteria | No; all unstarted backlog tasks | Narrow the source tasks by IDs/paths, project, priority, tags, text, repository, work type, or another clear predicate. |

Accept positional inputs in table order, named inputs, or clear natural language.
Reuse supplied values. Ask for missing required paths together and wait before dependent
work. Omitted selection means all unstarted backlog tasks; do not ask for optional criteria.
Ask about materially ambiguous supplied criteria before claiming work.

Resolve relative paths against the invocation working directory and report both absolute
paths. The source folder must exist; ask for a corrected path if it does not. Creating
the supplied pipeline parent folder is part of this request. Neither folder identifies
the task's actual workspace. Resolve that separately from the complete task and context.

For example:

```text
$tasknotes-worker "/notes/tasks" "/work/pipelines"
$tasknotes-worker task_directory="/notes/tasks" pipeline_directory="/work/pipelines" selection="project Alpha, high priority"
```

## Load the dependencies and select work

Read [tasknotes-toolkit](../tasknotes-toolkit/SKILL.md), its
[shared helper contract](../tasknotes-toolkit/references/helper-workflows.md), and
[simple-task-pipeline](../simple-task-pipeline/SKILL.md) before executing. Use the toolkit's
verified `tntk` launcher and read the focused helpers when performing their operations.
If a dependency is missing, locate its installed copy; if unavailable, report the blocker.
Do not substitute handwritten task frontmatter or another delivery workflow.

Inspect collection `config` and list the complete matching source records. Interpret
unstarted using the configured default backlog status, including the toolkit's supported
`none` status, rather than hardcoding `open`. Exclude active, completed, cancelled and
archived tasks from new work. Claims held by other runs remain unavailable. Explicit
selection narrows the backlog; it does not authorize taking active work, reopening
completed notes, or recovering another run's claims.

Use `next` for readiness; listing or a status check alone does not establish readiness.
Future scheduling, recurrence, claims and unresolved dependencies can leave matching
backlog tasks unavailable. Keep those tasks visible as remaining work. If source scans
include generated pipeline records, exclude the task files under identified pipeline run
directories, existing and new, from source selection. Never feed pipeline subtasks back
into this worker as source tasks, including when both supplied paths overlap.

Translate supported criteria to documented CLI filters. Evaluate remaining predicates
against the full records, without inventing CLI flags. Obtain enough ready records to
evaluate all matching candidates: a positive `--limit` at least as large as the complete
collection count is sufficient. Do not apply an unsupported predicate only after
`next --limit 1`, which can hide later matches. Preserve toolkit readiness ordering among
eligible matches. Read-only selection may inspect many tasks; claim only the one starting.

## Run one pipeline per source task

Reuse a stable host session/run ID, or generate a UUID once, as the source claim owner.
Use it for all source mutations. Read the complete source task and relevant requirements,
comments and attachments; resolve its workspace, repository instructions and existing
edits before starting delivery. Preserve the task's acceptance criteria and source
precedence. Ask only for genuinely missing requirements or execution locations.
Record the existing staged and unstaged changes in each affected repository so final
commits can include all changes belonging to this task while preserving unrelated edits.

Use the pipeline's default `approval=auto`. If the user explicitly requests manual
approval, follow that skill's gate: plan and obtain approval before claiming or mutating
the source, creating internal tasks or delivering work. Then perform the claim and
progress steps below and continue the approved pipeline in its existing directory.

For each ready matching source task:

1. Re-read the task and claim it with `start ID --claimed-by SESSION --if-match REVISION`.
   A failed or conflicting start is not ownership. Re-read and reconcile; never impersonate
   another owner. Pass the current inspected revision on every source write, re-reading
   after pipeline activity or human edits. Preserve unrelated metadata and prose.
2. Append a source progress note describing the requested outcome and that planning is
   starting. Supply the complete task, its ID and absolute note path, authoritative
   context, workspace, acceptance criteria and verification requirements to a fresh
   `$simple-task-pipeline` invocation. Its document path is `pipeline_directory`; its work
   request is to deliver this source task. Tell the pipeline that the worker handles the
   final task commit; require it to report all changed files and affected repositories.
3. Let the pipeline allocate a unique run subdirectory under that parent, following its
   naming and collision rules. Before delivery starts, record the source collection,
   ID/path, selection and source claim owner in the pipeline plan, then record the exact
   run/plan paths in a source note. This is a bookkeeping checkpoint, not a human approval
   gate. Keep the source note as the progress record; do not add a parallel worker backlog
   or status dashboard. Never reuse another source task's pipeline directory.
4. Execute the full pipeline, including its planning, internal TaskNotes tasks, reviews,
   acceptance checks and final verification. Its internal tasks belong in that run's
   `tasks/` folder. The worker owns source status/progress updates; pipeline workers own
   their internal tasks. Do not let a child complete or release the source task itself.
5. Append source notes at meaningful milestones: plan settled, delivery progress,
   verification/review results, changed approach, and any blocker. Include concise
   evidence and links to relevant artifacts, plus what remains. Do not wait until the
   pipeline ends to update the source task. A revision/ownership failure when recording
   progress must be reconciled before continuing dependent work; do not silently lose
   progress updates.
6. Compare actual results against every original acceptance criterion and the pipeline's
   required verification/reviews. Child completion or completed internal task counts
   alone are insufficient. Only after these pass, use `complete` with the source owner,
   current revision, concise evidence and links to the plan and deliverables:

   ```sh
   tntk "<task_directory>" --format json complete "<source-id>" --claimed-by "<session>" --if-match "<revision>" --message "<evidence and links>"
   ```

   Confirm the command succeeded and the source is complete with its claim cleared. If
   source bookkeeping fails after delivery, reconcile it using the existing evidence
   and pipeline; do not rerun successful delivery or claim completion prematurely.
7. Commit all changes belonging to this source task, including additions, modifications,
   deletions and any source-note/pipeline records stored in an existing Git repository.
   Follow the commit rules below. Do not start the next source task until every required
   commit succeeds. If completion bookkeeping succeeded but a commit fails, use the
   toolkit's `reopen` and `start` operations with fresh revisions to return the source
   to unfinished, owned work, then record the commit blocker. Preserve successful commits
   and partial delivery; finish the remaining work rather than repeating delivery.
8. Re-query the matching backlog and readiness after completion; dependencies may now be
   satisfied. Continue with the next matching source task without asking for routine
   approval. Selection is an exhaustive sweep, not the toolkit's bounded Deliver N request.
   Do not impose a task-count limit or stop after the first success.

When delegation is available, start one fresh pipeline agent for the selected source
task, with the inputs and boundaries above, and require milestone reports so the lead
can update its source note promptly. Supervise progress under the pipeline's watchdog
rules. Allow its reviewer/worker delegation within the host and pipeline's shared agent
budget. Never run two source-task pipelines concurrently. If delegation is unavailable,
invoke the same skill workflow directly with a fresh run per source task. Finish or stop
the current pipeline and its workers before starting the next source task.

## Commit each task

This skill's invocation authorizes the per-task commits; do not ask for commit approval.
Use the repository's configured Git identity and commit conventions. **Do not attribute
the work to an AI, agent, assistant, model or tool.** Do not add attribution text,
`Co-authored-by`, generated-by notices or other credit trailers to commit messages or
changed files. Do not override the author or change Git identity settings.

After verification, inspect the diff and stage every file/change belonging to this task,
including newly created files and removals. Preserve unrelated staged/unstaged changes;
do not sweep pre-existing user edits into the commit with an indiscriminate `git add -A`.
If a file mixes task changes and unrelated edits, stage the task's changes selectively.
Isolate the commit from unrelated changes already staged, preserving their staged state.
Use a concise message describing the result. Honor required repository commit checks;
do not bypass failed hooks or manufacture a commit when no changes exist. Report when
the verified task required no repository changes or its changes were already committed.
If hooks change delivered artifacts, verify the affected acceptance checks again before
finalizing the task.

When task changes span existing repositories, commit each affected repository and verify
that all task changes are included. Do not initialize a repository merely to version
notes or pipeline records outside Git; report those paths as unversioned. Retain commit
hashes for the final report and resumption. Source completion must be included when its
note is versioned; if recording a commit hash back into a versioned note, commit that
additional update too rather than leaving it dirty. A failed commit, missing identity or
unresolved staging conflict is a blocker. Never push or publish as part of this step.

## Blockers, interruption and resumption

An incomplete pipeline leaves its source task unfinished. Record the blocker, pipeline
path, delivered/verified portions and required next action with the toolkit's `note`
command, using `--section Blockers` where appropriate. Retain the claim while work is
actively running. Before moving to independent source work, stop this pipeline's workers
and release its source claim with the current owner and revision. Release preserves
partial work and returns the task to the backlog; it does not mean resolution.

Avoid immediately selecting that released task again. Revisit a blocked task only when
new evidence, a completed prerequisite or a user answer changes its blocker. Continue
other ready matching tasks while a question is pending. Do not expand selection to an
unselected prerequisite without authorization. If nothing matching can advance, report
the exact remaining tasks and blockers, request the needed decision/input, and pause
with the sweep incomplete. Waiting for a future schedule or an unsupported recurring
lifecycle is a blocker, not permission to bypass toolkit readiness. Obtain permission
before reducing scope or deferring required work, as the pipeline requires.

On resume, read source progress notes, inspect claims and workspaces, and locate their
linked pipeline plans/internal tasks before selecting new work. Resume a prior task
owned by this live run even though it is now active and no longer in the default new-work
selection. Do not copy an unfamiliar owner ID from a note to take its claim; follow
toolkit recovery rules for explicitly authorized abandoned work. Released unfinished
tasks resume their linked pipeline when selected again, without creating a duplicate
run or internal tasks. If interruption left no source link, inspect plans under the
supplied parent for the recorded source identity before allocating another run; ask if
the association is ambiguous. Preserve completed work and adequate review evidence.
Also reconcile completed source notes with repository history: interruption between
completion and committing leaves pending finalization. Finish those commits before
starting another source task; reuse successful commits and create no empty duplicates.

If asked to stop, stop the current pipeline's workers, record the checkpoint, release
this run's source claim when no work remains active, and report the exact resume paths.
Never release another run's claim merely because it looks old.

## Finish

Before declaring success, re-list the source collection with the same criteria and
reconcile it with the tasks worked by this run. An empty `next` result alone does not
prove resolution. All matching source tasks must be verified complete with their required
commits successful; report blocked, claimed, scheduled, recurring, externally
cancelled/archived or otherwise unavailable
selected work honestly. A human changing a worked task's status does not supply delivery
evidence. Stop only with success, an explicit user stop, or a clearly reported pause
for blockers; never describe a partial sweep as resolved.

Report the source folder, pipeline parent, effective selection, worked/completed counts,
completed IDs and pipeline links, verification results, and any remaining IDs with their
blockers and resume locations. Include commit hashes by task/repository and any unversioned
record paths. When no eligible source tasks matched initially, report that outcome
without creating a pipeline or claiming to have delivered tasks.
