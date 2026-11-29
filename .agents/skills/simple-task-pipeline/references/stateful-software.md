# Stateful software verification

Use this when requested behavior depends on concurrent workers, persisted progress,
identity-bound ownership, or recovery after interruption. Keep the relevant analysis in
the existing plan and task notes; do not create another document suite or test every
theoretical interleaving.

## Plan from the contract

Identify the invariants the request requires across components, and name the code that
will enforce each one. Examples include a write forbidden after a drain acknowledgement,
ownership retained until verified transfer, or an accepted cancellation surviving restart.
Check the current callers and mutation paths; an assumed shared guard or existing cleanup
capability needs source evidence. Define the test that would expose a violation before
choosing a convenient interface or mock.

For each relevant irreversible effect or handoff, distinguish the external effect from
its durable checkpoint. Consider interruption before the effect, after it lands but before
its reply or checkpoint, and after the checkpoint. Include retry-limit and rollback
bookkeeping where it controls recovery. A restart test reconstructs the worker from
persisted state, including an unrecorded successful effect; restarting only between
completed step markers misses that boundary. Verify both eventual progress and retained
custody when progress is impossible.

## Exercise the integration boundary

- **Concurrency:** pause a real mutation or deferred write after its permission check,
  then start the competing operation. Prove what establishes quiescence and when it
  acknowledges the drain. A fence check stops future admission; it does not by itself
  drain an issued request. Exercise the production coordination path, rather than have
  the test toggle a flag and declare the worker drained.
- **Snapshots and identities:** distinguish advisory reads from the final authoritative
  snapshot. Exercise state created between them, and concurrent protection or ownership
  edits after the snapshot. Verify what must be preserved, rejected, refreshed, or
  transferred under the contract, including lost replies and foreign replacements.
- **Recovery input:** distinguish an originally absent artifact from a missing, corrupt,
  or changed artifact that the operation recorded as present. Verify against the saved
  identity/content; successful reads of current state alone do not prove preservation.
- **Cleanup and release:** inventory all locations and credential/ownership records the
  contract names. Check positive effects and prohibited effects for each policy branch.
  A statement that existing machinery handles cleanup needs a traced, exercised path.
  Verify any required durable release disposition separately from clearing a repair flag.
- **Competing requests:** issue relevant destroy, cancel, or release requests during
  unresolved handoffs, including after an effect but before its checkpoint. Prove that
  accepted intent persists and reaches the correct identity after recovery.

Use fakes that enforce the semantics the test depends on, such as UID/resourceVersion
conflicts and delayed garbage collection. Add a check through real component/store
boundaries when separate mocks could agree on the same false assumption. Use controlled
clocks consistently across setup and execution when deadlines affect the scenario.

## Challenge completion

Choose a plausible noncompliant implementation for each material invariant and ask
whether the cited check would fail for it. For example, could a permission-only check
pass the supposed drain test, or could a worker abandon work at the retry cap while the
restart test still passes? Strengthen the relevant assertion or disclose the evidence
gap. A focused fault or counterexample test is more useful than another generic review.

Map the final evidence back to the source requirement, including its ordering and
negative guarantees. Unit tests, stub integration, and live system verification establish
different claims; name the level actually exercised and retain required missing levels
as unfinished work.
