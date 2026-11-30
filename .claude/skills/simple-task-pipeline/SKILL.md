---
name: simple-task-pipeline
description: Plan and complete scoped work through a lightweight pipeline with a concise plan, TaskNotes tasks, independent review, and final verification. An optional approval=manual argument gates the plan on the user's approval before execution (default approval=auto runs without human plan approval). Use for research, analysis, writing, software, or mixed workflows, including resuming an existing run; not for planning-only requests.
argument-hint: "[approval=auto|manual] <document path> <work request> | [approval=auto|manual] resume <pipeline directory>"
---

# Simple task pipeline

## Arguments

$ARGUMENTS

Turn the user's request into a reviewed plan, a small set of tasks, and verified results.
Choose stages that fit the outcome: research may gather evidence, compare findings, and
synthesize an answer; writing may outline, draft, and verify; software may test, implement,
and integrate. Combine or omit stages as appropriate. Apply software requirements to
software tasks within mixed workflows, without imposing them on unrelated stages. No
phase approvals other than the optional plan-approval gate, no orchestration scripts,
mandatory document suites, or repeated reviews of unchanged work.

## Inputs and boundaries

### Approval mode

The `approval` parameter decides whether the plan needs the user's approval before
execution. It is usually the first argument. Accept `approval=auto`, `approval=manual`,
and the equivalent spellings `approval:<value>`, `--approval=<value>`, and the two words
`approval auto` or `approval manual`, case-insensitive.
Remove the token from the arguments before reading the rest as the document path and
work request.

- **`auto`** (the default when no `approval` token is given): no human approval of the
  plan. Independent review replaces it, and execution continues once the plan is sound.
- **`manual`**: the user must approve `plan.md` before any task is created or any
  delivery work starts. See [Plan approval gate](#plan-approval-gate).

Only an explicit `approval` token sets the mode. Do not read a bare word such as
"manual" in the request as the parameter: "manual testing research" is a work request.
If an `approval` token has any other value, stop and ask the user which mode they want;
do not fall back to `auto` silently. Record the mode in the plan.

### Work inputs

Obtain two inputs, reusing anything already supplied:

- **Document path:** the parent directory containing this and possibly other pipelines.
- **Work request:** the outcome the user wants completed.

Ask for missing inputs. Inspect relevant source material, local instructions (`CLAUDE.md`,
`AGENTS.md`), and existing edits before planning. Ask only clarifying questions that affect
correctness, scope, or ability to proceed; batch them into one AskUserQuestion round where
possible. Resolve routine choices yourself and record material assumptions. Continue useful
independent work while answers are pending, but do not guess answers needed for dependent
work. In `manual` mode, that independent work is limited to research and planning until the
plan is approved.

Establish which source governs acceptance before summarizing it. Read the current
requirements and relevant comments or attachments, preserving any explicit precedence
or revision rule. Historical designs and implementation notes do not override a current
contract. Resolve conflicts against those sources; record a material unresolved conflict
instead of silently choosing the easier behavior. A plan is an execution aid, not a
replacement specification.

For each new run, create its own subfolder under the supplied document path. Derive a
short, filesystem-safe name from the requested work, such as `offline-support-research`.
If that name already exists, append an unused suffix such as `-2`; never reuse or overwrite
an existing directory for a new run, even for a similar request. Call the resulting path
`<pipeline-directory>`. Keep this run's `plan.md` and `tasks/` inside it, not directly in the
parent directory. Preserve sibling pipelines and any other existing parent contents.
Report the selected pipeline directory so the user can find and resume it.

For a resume request, resolve the existing run before writing: accept its exact pipeline
directory, or identify it from the supplied parent and request context. Ask which run only
if the match is ambiguous. Reuse its directory, plan, task IDs, claim identifier, and
completed work without creating another subfolder. Resume older layouts in place rather
than relocating records. An explicit `approval` argument on resume overrides the mode
recorded in the plan; otherwise use the recorded mode, or `auto` if the plan records none.
Record a changed mode in the plan.

Resolve the actual workspace, source locations, and deliverable destination separately
from the records directory, using the request and existing context. Record these and the
pipeline directory in the plan; do not assume the planning folder is the workspace or
that every pipeline needs a repository. Ask only when a necessary location is ambiguous.
If the pipeline directory or workspace is outside the Bash sandbox's writable paths, file
writes through the Write and Edit tools still go through the normal permission prompt, but
`tntk` runs through Bash; report a sandbox denial to the user rather than bypassing it.

The request bounds the work. Choose the smallest complete solution with quality
appropriate to its use; adjacent improvements do not become requirements. Escalate only
when unsure how to proceed or when scope must change, while honoring host permissions
and explicit authorization limits. Completion requests do not themselves authorize
publishing, deploying, or other external actions outside that scope. Apart from the
`approval=manual` gate, do not ask for routine plan or task approval.

**Obtain the user's explicit permission before reducing requested scope or deferring
requested work, including required verification.** Difficulty, time pressure, an
unavailable environment, reviewer advice, or recording a follow-up does not supply that
permission. Explain the proposed omission or deferral, why it is needed, and what would
remain undone, then wait for the user's decision before adopting it. Until permission
arrives, retain the original scope and keep the affected work unfinished; continue
independent authorized work where useful. Honor permission already granted for that
specific scope change without asking again.

## 1. Plan and challenge

Write `<pipeline-directory>/plan.md` with only enough detail to execute and verify:

- Requested outcome, scope boundaries, work/source/output locations, and material assumptions.
- Approach and deliverables, each with observable acceptance criteria.
- Verification appropriate to the work, and task order or dependencies where needed.
- An `Approval:` line giving the mode (`auto` or `manual`) and, for `manual`, its status
  (`pending`, or `approved <date>`).

For requests with multiple requirements, keep a compact coverage list in the plan linking
each source requirement to its deliverable/task and intended verification; reuse source
identifiers where available. Preserve material qualifiers, ordering, failure behavior,
and explicit prohibitions. Inline criteria suffice for a small change; no separate
traceability document is needed. Assign a verification owner for requirements that cross
task or component boundaries, so package-local success cannot leave them unowned.

**Independently review the plan before execution.** Launch a fresh reviewer with the Agent
tool: the `plan-reviewer` agent type when available, otherwise `general-purpose`. Give it
the request, settled answers, plan path, and relevant source context, including the
authoritative requirements and their precedence, not only your summary. Check coverage,
feasibility, unnecessary scope, and whether verification can demonstrate success. Use a
suitable available persona if helpful; do not start another planning pipeline. For every
internal review, require findings to identify the unmet requirement or concrete failure,
supporting evidence, and smallest useful correction. Keep optional suggestions separate;
they do not become tasks without an in-scope need.

For software development, including software stages of mixed workflows, judge the
change's complexity and record a brief rationale in the plan. If complexity is **moderate
or higher**, also invoke the `arch-plan-reviewer` skill with the Skill tool on the plan
before execution, **in addition to** the independent plan review above. Base the judgment
on component interactions, design decisions, and change risk rather than file count alone.
Pass the plan path and relevant source paths as its arguments, for example
`args: "<pipeline-directory>/plan.md <source-path> --max-agents=1"`, and follow that
skill's review workflow. Keep `--max-agents` within the remaining three-subagent budget,
including nested reviewers; use `--max-agents=0` when delegation is unavailable or no slots
remain. If the skill cannot be located or run, report the blocker rather than silently
skipping the required review. Reassess complexity when the plan's scope or approach
materially changes.

If delegation is unavailable, perform a separate critical pass from the original request
and source evidence. Record that this was a self-review, not an independent agent review.
Resolve supported findings from all applicable plan reviews and record brief results in
the plan. Revisit changed decisions only if a material issue remains. Escalate unresolved
choices, not routine reviewer feedback. Once the plan is sound, continue directly to task
creation in `auto` mode; in `manual` mode, go to the approval gate below first.

For software development, make the plan **test forward**: define expected behavior and
regression coverage before implementation. For each behavior change, add or adjust a
meaningful test first and observe the relevant failure before fixing the code. Confirm
that it fails for the missing behavior, not broken setup, imports, or an unrelated error.
Record the check/command and relevant failing and passing results in the task note.
An undefined new API or other compilation failure proves only missing scaffolding:
once the test builds, observe an assertion fail for the required behavior before fixing
it. Derive assertions from the source requirement, not merely the chosen implementation.
Distinguish pre-existing failures from regressions using targeted baseline checks when
needed; do not silently absorb unrelated repairs. Where no useful automated test applies,
define and run the cheapest credible check and explain the limitation; do not add tests
that mirror implementation or match wording.

For software that changes concurrent workers, durable state, ownership, or recovery,
read [stateful software verification](references/stateful-software.md) before planning
its tests and apply it again during final verification. Use only the failure boundaries
relevant to the requested behavior; ordinary edits do not need this analysis.

For research, define the questions, source boundaries, required currency, and what
sufficient evidence would look like before searching. Use authoritative sources where
available, retain source references for substantive claims, and distinguish evidence,
inference, conflicting findings, and unknowns. Stop when the agreed questions and coverage
are addressed or the bounded search yields a documented evidence gap; do not broaden the
inquiry indefinitely. An inconclusive finding can be valid if its limits are explicit,
but do not claim a resolved question without supporting evidence.

For analysis or data work, check inputs, methods, calculations, and reproducibility as
appropriate. For writing or documentation, check factual support, audience, completeness,
and usability. Define equally concrete checks for other outputs. Use these within the
same plan and tasks, without requiring additional research or review document suites.

### Plan approval gate

Skip this section in `auto` mode.

In `manual` mode, ask for approval only after every applicable plan review (independent
and, where required, `arch-plan-reviewer`) has finished and its results are recorded in
the plan, and only when no subagent is still running: AskUserQuestion holds the turn.
Set the plan's approval status to `pending`, then ask with AskUserQuestion. The user may
see only the question dialog, so the question must stand alone: give the full absolute
path of `plan.md` and a summary of three to five lines (outcome, deliverables, main
decisions or assumptions, verification). Offer these options:

- **Approve**: execution continues.
- **Request changes**: the user says what to change (also through "Other" free text).
- **Stop**: leave the plan unapproved and end the run.

On a change request, revise the plan. If the change is material (scope, deliverables,
approach, or verification), review the changed parts again as in section 1; otherwise
skip another review. Then ask again. Do not create tasks, claim work, or change
deliverables until the user approves. On approval, record `Approval: manual — approved
<date>` in the plan and continue to section 2. On **Stop**, report the pipeline directory
and that the plan awaits approval; a later resume returns to this gate.

After approval, ask again only if the plan's scope, deliverables, or approach changes
materially during execution. Routine task additions or corrections inside the approved
scope do not need another approval. The scope-reduction permission rule above applies in
both modes.

## 2. Create the tasks

Create `<pipeline-directory>/tasks/`. Load the `tasknotes-toolkit` skill once with the
Skill tool and use it to create and maintain tasks. Pass the tasks directory and say that
this pipeline is loading it as its task workflow, so it neither asks for the directory nor
stops after listing the backlog:

```
Skill: tasknotes-toolkit
  args: "<pipeline-directory>/tasks -- loaded by simple-task-pipeline as its task workflow; owner/claim id is <run-claim-id>; do not ask for the directory and do not stop after listing the backlog"
```

If the Skill tool cannot load it, read `../tasknotes-toolkit/SKILL.md` beside this skill
instead. Use its verified `tntk` launcher and current CLI, not hand-written
task frontmatter or a parallel checkbox backlog. If the dependency is missing, locate the
installed skill; if unavailable, explain the blocker instead of silently substituting a
workflow.

Break the plan into the fewest coherent, independently verifiable tasks. Cover every
planned deliverable and final integration/verification work; combine closely related
work rather than creating a task for each tiny action. Each task explains its outcome,
scope, acceptance criteria, and verification with enough context to resume. Link to the
plan and relevant source requirements for shared context. Retain their material
qualifiers in task acceptance; do not weaken them while dividing the work. Record
dependencies through the toolkit's `blockedBy` field
when needed so dependent tasks are not offered as ready.

Use one project identifier for this run. Generate one claim identifier for the run (a
UUID, created once), not the current Claude Code session ID: a resume usually happens in
a new session, and claims keyed to an old session would force recovery. Record the project
identifier, the claim identifier, and created task IDs in the plan, and reuse the recorded
claim identifier on resume. In an existing folder, preserve existing records and operate
only on this run's tasks.

Keep the footprint to the plan, task notes, and actual deliverables or necessary evidence.
The plan holds scope and shared decisions; TaskNotes holds task status and progress.
Do not maintain duplicate status tables, logs, dashboards, or generated summaries.

## 3. Work the tasks

Follow the `tasknotes-toolkit` workflow throughout execution, using the run's recorded
claim identifier as the owner.

Select ready tasks for this run. Read the complete task, claim it with `start`, and use
the same owner for subsequent mutations. Work in dependency order, record meaningful
progress and blockers with `note`, and `complete` only after verifying acceptance criteria,
with concise evidence. Follow toolkit revision and ownership rules. Claim only work being
started, not the entire backlog.

For software, follow the planned test-first sequence, implement the scoped change, and
run relevant repository checks. For other work, verify acceptance criteria using suitable
sources, calculations, artifact inspection, or other evidence. An unverified deliverable
is unfinished.

Handle ordinary failures and in-scope corrections autonomously. Keep blocked tasks
unfinished, continue independent tasks where useful, and escalate only if a decision or
scope adjustment is required. Add or revise tasks for necessary in-scope discoveries;
update the plan if its approach materially changes and check those changes internally
before relying on them (in `manual` mode, see the re-approval rule in the gate section).
If implementation or tests contradict a required behavior, reopen the affected work;
changing the plan, tests, or documentation to describe the weaker behavior does not
resolve the requirement. Record a necessary scope change as unresolved and follow the
permission rule above before reducing scope or deferring work. Optional improvements stay
outside the run.

The lead agent also needs a progress check: repeated failed attempts, replanning, or
searching without new evidence require a changed approach or independent diagnosis.
Record what failed and what the next approach will resolve. Do not repeat the same
attempt indefinitely; if no sound path remains, record the blocker and escalate.

### Optional delegation and watchdog

Use up to **three subagents at a time** through the Agent tool, including nested reviewer
agents and agents launched by skills such as `arch-plan-reviewer` and `reviewomatic`.
Do not use the Workflow tool unless the user has explicitly opted into it. Delegate only
when it saves effort or provides independent judgment; prefer one writer for shared files.
Give workers bounded tasks, acceptance criteria, permitted files, the task directory and
claim identifier, and instructions to record progress or blockers with `tntk note`. Keep
ownership unambiguous; the assigned task owner uses the toolkit to record status.

Background agents notify you when they finish; do not poll in a loop. While they run,
continue independent work, and check their progress at reasonable points from artifact
evidence (task notes, changed files) or with SendMessage. If a worker shows no progress
over two checks or repeats the same failed approach, inspect once for a slow but
progressing operation. Stop stuck workers with TaskStop, inspect partial work and claims,
then retry with a narrower brief or do the work yourself. Do not loop identical retries.
Preserve useful work and follow toolkit recovery rules before transferring ownership.
Escalate if you still cannot find a sound way forward.

## 4. Verify the whole result

After delivery tasks are complete, compare actual artifacts and evidence against the
authoritative requirements as well as the reviewed plan and original request. Reconcile
the coverage list with actual assertions/checks and their results; a test name, green
package suite, or worker's completion note is not evidence for a stronger claim than
the check exercises. Distinguish implemented, verified, failed, and unverified outcomes.
Look for missing outcomes, integration failures, unsupported claims, and accidental
scope expansion. Completed task counts alone do not
establish success. For non-software work, use a fresh reviewer agent (for example
`doc-reviewer` for documents, or `general-purpose`) when delegation is available; otherwise
use a distinct critical pass and disclose that limitation. For software, reviewomatic
supplies the independent change review below; supplement it only with acceptance/integration
checks it does not cover, rather than another generic review.

**If any tasks involved software development, including within a mixed pipeline,
invoke the `reviewomatic` skill with the Skill tool in local mode.** Its first argument is
the bare mode `local`, followed by `--max-agents=N` and a free-text scope rider after
`--`, for example:

```
Skill: reviewomatic
  args: "local --max-agents=2 -- scope is fixed to this run's changes: <files or git range>, including new untracked files <paths>; pre-existing user edits in <paths> are out of scope; do not ask about scope"
```

Follow its local-mode routing. Include tracked and newly created files and distinguish
pre-existing user edits. Keep `--max-agents` within the remaining three-subagent budget,
including downstream delegation; use `--max-agents=0` if none remain. Generic self-review
does not replace this required software review. If the skill cannot be found or run,
report the blocker and do not claim final verification passed.

On resume, reuse recorded review evidence when it covers the same requirements and
complete current change set. Review changed or previously unreviewed scope, or material
new evidence, rather than repeating an adequate review of unchanged work. A task note
that merely says "review done" does not establish that coverage.

Give the reviewer access to the original request and authoritative requirements, the
actual change scope, and known verification limits. Treat implementation descriptions
and worker conclusions as claims to check. Ask the existing review to challenge material
acceptance gaps and cross-component invariants; do not add another generic review stage.

Address valid findings within scope, recording corrective tasks or reopening affected
ones through the toolkit. Verify fixes and review affected changes again as needed;
avoid restarting successful checks without reason. Do not fix unrelated findings under
this request. Close final verification only when planned acceptance criteria and required
reviews are satisfied; keep blockers and unverified work explicit.

Preserve actual gate results: a nonzero exit remains failed even when its cause is
verified as pre-existing; a skipped test is not a pass. Report baseline failures and
supported exceptions separately. Required checks that cannot run, including live
integration checks, remain unverified work rather than silently becoming follow-ups.
Obtain the user's permission before deferring them, even when the deferral is disclosed.
Keep the affected verification task open when a required acceptance criterion remains
unmet; completion language and task status must agree with the evidence.

## 5. Report and resume

Report what was planned, the approval mode and outcome (`auto`, or `manual` with when it
was approved), what was delivered, how many tasks were worked and completed, verification
and review results, and critical limitations, blockers, or scope decisions. Link the
pipeline directory, plan, tasks folder, and useful deliverables. If incomplete, say so and
identify remaining tasks; do not present partial delivery as success.

On resumption, resolve the existing pipeline directory as above, read its saved plan
and task notes, verify current artifacts, and continue unfinished work without recreating
the plan or duplicating tasks. If the effective mode is `manual` and the plan is not yet
approved, return to the approval gate before creating or working tasks. Inspect
claims before reclaiming abandoned work using toolkit recovery rules. If asked to stop,
stop workers, leave accurate task notes and ownership state, and report where to resume.
No separate pipeline state engine is needed.
