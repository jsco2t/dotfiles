# Examples: before and after

This file shows text before and after the change to STE.
The examples are our own examples. They are not from the specification.

## Example 1: Procedural text

Before:

> Prior to commencing the installation, it should be ensured that all
> components have been thoroughly inspected for damage, and any defective
> parts should be replaced immediately; failure to do so may result in
> system malfunction.

After:

> Before you start the installation, examine all the components for damage.
> If you find a defective part, replace it immediately.
> A defective part can cause a system malfunction.

The change: imperative commands, no passive voice, no "should", no semicolon, short sentences.

## Example 2: Descriptive text

Before:

> The fuel system incorporates a number of interconnected subsystems which
> are constantly being monitored by the engine control unit, which has been
> designed to automatically compensate for variations occurring in fuel
> pressure, thereby ensuring optimal engine performance at all times.

After:

> The fuel system has a group of connected subsystems.
> The engine control unit monitors these subsystems.
> If the fuel pressure changes, the unit adjusts the flow.
> Thus, the engine performance stays in the correct range.

The change: one topic in each sentence, active voice, no "-ing" verb forms, specific statements.

## Example 3: Warning

Before:

> Extreme caution should be exercised when working in proximity to the
> high-voltage terminals as serious injury could potentially occur.

After:

> WARNING: Do not touch the high-voltage terminals.
> The terminals can cause injury or death to personnel.

The change: a command comes first, then the risk. No vague words.

## Example 4: Vertical list

Before:

> Ensure that you don't smoke, use open flames, or operate electrical
> equipment when refueling the aircraft.

After:

> When you refuel the aircraft:
>
> - Do not smoke.
> - Do not use open flames.
> - Do not operate electrical equipment.

The change: a vertical list, and "not" occurs again in each item.

## Example 5: Software documentation

Before:

> The configuration file should be backed up before making any changes,
> since incorrect modifications can render the application unusable,
> requiring a complete reinstallation.

After:

> Before you change the configuration file, make a backup of the file.
> An incorrect change can cause a failure of the application.
> After such a failure, you must install the application again.

The change: imperative, condition with a comma, no "-ing" verb forms, one topic in each sentence.

## Example 6: Software documentation with domain terms

This example shows the tuning of this copy. Domain vocabulary stays. Plain,
direct sentences and no gate-keeping words come in.

Before:

> Obviously, you'll simply want to make sure that your kubelet serving
> certificates have been properly bootstrapped before attempting to bring up
> workers, since the operator is responsible for approving them; failure to
> do so may result in `kubectl logs` and `exec` mysteriously ceasing to
> function across the entire cluster.

After:

> Bring up the control plane before you join workers.
> Each worker gets a kubelet serving certificate through the bootstrap
> process, and the operator approves these certificates.
> If the operator does not approve a certificate, `kubectl logs` and `exec`
> do not work on that node.

The change: no gate-keeping words ("obviously", "simply"), no semicolon, active
voice, short sentences, one topic in each sentence. The domain terms ("kubelet
serving certificate", "bootstrap", "operator", "approve") stay, because they
are the technical names of the subject.
