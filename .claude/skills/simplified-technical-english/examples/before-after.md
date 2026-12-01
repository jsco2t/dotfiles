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
> If the fuel pressure changes, the unit automatically adjusts the system
> to keep the engine performance in the correct range.

The change: related facts stay connected, and the response to pressure
changes stays automatic. The source does not specify which part the unit
adjusts, so the rewrite does not invent that detail.

## Example 3: Warning

Before:

> Extreme caution should be exercised when working in proximity to the
> high-voltage terminals as serious injury could potentially occur.

After:

> WARNING: Do not touch the high-voltage terminals.
> The terminals can cause serious injury.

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
> Such a failure can require you to install the application again.

The change: direct instructions and a clear consequence. Reinstallation
stays a possible outcome, rather than a requirement after every failure.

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

> Before you bring up workers, make sure that their kubelet serving
> certificates are ready through the bootstrap process.
>
> The operator is responsible for certificate approval. If the certificates
> are not ready, `kubectl logs` and `exec` can fail across the cluster.

The change: no gate-keeping words and no invented control-plane prerequisite.
The rewrite preserves the possible failure and the scope stated in the
source. This excerpt assumes the document already explains its domain terms.
If the approval process or failure scope needs clarification, check the
system documentation rather than silently supplying different behavior.

## Example 7: Connect facts into an explanation

Too terse:

> NVIDIA's GB200 design uses NVLink within an NVL72 rack and InfiniBand for communication across racks.
> Its storage and management networks use separate Ethernet connections.
> These are complementary roles. [GB200 reference architecture](https://docs.nvidia.com/dgx-superpod/reference-architecture-scalable-infrastructure-gb200/latest/dgx-superpod-components.html)

After:

> NVIDIA's GB200 reference architecture uses different networks for communication
> within a GPU rack, between racks, and with storage and management services.
> Within an NVL72 rack, NVLink connects the 72 GPUs so they can exchange data.
> InfiniBand provides the compute network for GPU communication across racks,
> while Ethernet carries storage and management traffic separately from that
> compute network. Each network therefore serves a different part of the
> system's communication needs. [GB200 reference architecture](https://docs.nvidia.com/dgx-superpod/reference-architecture-scalable-infrastructure-gb200/latest/dgx-superpod-components.html)

The change: the paragraph introduces the division of work and explains each
role before drawing the conclusion. The added detail comes from the cited
architecture. The claim stays specific to that design, rather than all GPU
clusters. No unsupported performance guarantee or design motive is added.

## Example 8: Keep conditions and explain an unfamiliar term

The following fictional service specification supplies all facts for this
example. No external system behavior is implied.

Before:

> The service uses a write-ahead log (WAL): it records each update on disk
> before changing the main data file, allowing committed updates to be
> replayed after a crash, provided the log remains intact. A damaged log
> may require recovery from a backup. This mechanism does not protect
> against loss of the disk.

Too terse:

> The service uses a WAL. It can recover after a crash.

After:

> The service records each update in a write-ahead log (WAL) on disk before
> it changes the main data file. After a crash, it can apply the committed
> updates from this log again to recover them, if the log remains intact.
> A damaged log may require recovery from a backup, and the log does not
> protect against loss of the disk.

The change: readers learn what the log does and how it supports recovery.
The conditions and limits stay visible. Merely expanding "WAL" or linking
to a glossary would not explain the mechanism. No claim about protection
against disk loss replaces the narrower promise of crash recovery.

## Example 9: Keep a procedure compact

Before:

> Simply copy `config.yaml` to `config.yaml.bak` before changing it, because
> the backup gives you the previous configuration if you need to restore it.

After:

> Before you edit `config.yaml`, copy it to `config.yaml.bak`.
> This backup gives you the previous configuration if you need to restore it.

The change: the step stays direct, its reason remains, and no background
lesson is added. Fuller explanation is useful where it resolves a gap.
It is not a requirement to make every passage longer.
