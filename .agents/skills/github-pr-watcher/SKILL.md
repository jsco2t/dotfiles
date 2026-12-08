---
name: github-pr-watcher
description: Repeatedly run github-pr-fixer on a pull request, waiting 10 minutes after repairs or while checks and reviews are pending, until all checks pass and the PR is ready to merge. Use when asked to watch a PR through CI and review, automatically fix issues, or keep rerunning github-pr-fixer until merge readiness.
---

# GitHub PR Watcher

Run [github-pr-fixer](../github-pr-fixer/SKILL.md) in a loop until the PR passes all checks and is ready to merge. The fixer owns investigation, repairs, verification, and PR updates; this skill owns repetition, waiting, and the readiness decision.

## Inputs and authorization

- Accept a PR URL or number; if omitted, resolve the current branch's PR through the fixer. Retain the resolved URL and repository for every subsequent iteration, even if the checked-out branch changes.
- Invoking this watcher authorizes the fixer's normal fixes and PR updates, including commits, pushes, evidence-based replies, and thread resolutions, subject to its safeguards. Do not ask again for routine iterations. Forward any user limits, such as no-push or no-rebase, to every fixer run.
- Never merge the PR, enable auto-merge, bypass repository rules, change draft status, or approve reviews on the user's behalf. Workflow dispatch or manual reruns retain the GitHub toolkit's separate authorization requirements.

## Loop

Read the fixer's instructions before the first iteration. Invoke it through the available skill mechanism, or follow its `SKILL.md` directly when no invocation tool exists. Run iterations sequentially and wait for the entire fixer run to finish before deciding what comes next.

1. **Run `github-pr-fixer`** on the same PR with permission to fix and update it within the user's limits. First refresh the PR's state; if it has been merged or closed, stop before making changes. Retain the fixer's outcome, head SHA, actions taken, remaining problems, and any failed operations. Its report that a PR is clean means no issues were found; it does not establish merge readiness.
2. **If issues were handled**, including a code fix, rebase, or review-thread reply/resolution, wait 10 minutes and restart at step 1. Always perform this wait and another full fixer pass after repairs, even if checks already appear green. If a fix or required action could not be completed, apply the stopping conditions below instead.
3. **Otherwise, fetch fresh readiness evidence** as described below. If checks, reviews, or GitHub's mergeability evaluation remain pending, wait 10 minutes and restart at step 1. Newly discovered failures or threads also require another fixer pass after the wait.
4. **If all readiness conditions hold**, exit the loop and report success. Do not merge.

Continue without asking the user to request the next iteration. There is no default iteration limit; honor any user-specified time or iteration limit and report an incomplete outcome when it is reached.

## Readiness evidence

Use the fixer's local GitHub toolkit for fresh PR identity, **all** checks, and unresolved threads:

```bash
python3 "$HOME/.local/bin/github-toolkit/ghtk" pr get PR_URL --json
python3 "$HOME/.local/bin/github-toolkit/ghtk" pr checks PR_URL --json
python3 "$HOME/.local/bin/github-toolkit/ghtk" pr threads PR_URL --unresolved-only --json
```

Do not use `--failing-only` to determine completion: it hides pending checks. Include both check runs and legacy commit statuses. Inspect raw conclusions as well as summary buckets; missing or unknown conclusions cannot prove a pass.

The toolkit's PR summary lacks merge-readiness and review-decision fields. Supplement it with a read-only GitHub CLI query:

```bash
gh pr view PR_URL --json url,state,isDraft,headRefOid,mergeable,mergeStateStatus,reviewDecision,statusCheckRollup
```

Use the actual resolved URL in place of `PR_URL`. If this command is unavailable, obtain equivalent evidence through a supported read-only API; do not infer readiness from the fixer's clean report.

Report success only when all of these hold for the **current remote head**:

- The PR is open and is not a draft.
- All applicable checks have finished successfully, with no failed, queued, running, pending, or expected-but-missing checks. Accept neutral or skipped conclusions only when repository policy accepts them. An empty check list alone is insufficient; establish that the repository intentionally requires no checks before treating it as complete.
- Required reviews are satisfied, no changes are requested, and no unresolved review threads or fixer problems remain. An empty review decision is acceptable only when approvals are not required.
- GitHub confirms the PR is mergeable and its merge state permits merging under repository rules, without a bypass. Unknown mergeability, a blocked merge state, outstanding approvals, or a draft PR means keep waiting, even when observed checks are green.

Compare the checks' `sha` and readiness query's `headRefOid` with a final fresh PR `headSha` before declaring success. If the head changed during the fixer pass or readiness reads, discard the readiness decision, wait 10 minutes, and rerun the fixer against the new head. Never reuse checks or approvals from an older head as evidence for the new one.

## Waiting

After each nonterminal iteration, give a brief progress update: iteration number, PR URL, what was fixed or remains pending, and the next check time in UTC. Keep a compact running record of fixes, pushes, and outstanding items for the final report.

Wait an actual **10 minutes (600 seconds)** from the end of the iteration before starting the next fixer run. Use available waiting tools in intervals of at most 60 seconds so user instructions can interrupt the wait. Track a deadline and wait the remaining duration if a tool returns early; an early return does not complete the delay. Keep progress updates brief and respect the host's update cadence.

Keep the watch active in this session; do not end the turn with a promise to check later or create a recurring automation. If the environment cannot maintain the wait, report the interruption and the last known state without claiming success.

## Stopping conditions and report

Pending checks and reviews are normal loop states. Stop without claiming readiness if the fixer reports a blocker requiring user input, cannot verify or push a fix, or cannot act within the user's limits. Also stop if authentication, permissions, or missing evidence prevents a reliable decision. Do not retry a known blocked mutation indefinitely; report the exact blocker and the action needed to resume.

If the user cancels, stop. If the PR is merged or closed, stop and report that actual state; do not present a closed PR as ready to merge or claim this watcher merged it.

On success, report the PR URL, verified head SHA, number of iterations, a brief summary of repairs (if any), and that all checks passed and the PR is ready to merge. On any other exit, report the last known state, completed repairs, and what remains. Never report success solely because fixes were pushed or no failures were found.
