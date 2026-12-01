# Upstream

This skill is a modified fork of a third-party skill. The original files were
vendored into `.claude/skills/simplified-technical-english` on 2026-11-25.
A tuned, agent-neutral copy was added under `.agents/skills` on 2026-11-28.
Since 2026-11-30, both locations carry the same maintained version, including
this provenance document. Neither location is a pristine upstream mirror.

| | |
|---|---|
| Source repository | https://github.com/0xpili/simplified-technical-english |
| Author | 0xpili |
| Commit copied | [`1e148d670cba46685ad2b4c3f2354a637a7fdbbe`](https://github.com/0xpili/simplified-technical-english/tree/1e148d670cba46685ad2b4c3f2354a637a7fdbbe) (branch `main`, committed 2026-08-16) |
| Date copied | 2026-11-25 (Claude); 2026-11-28 (agents fork) |
| Local modifications | Yes. See the list and changelog below. |

## License at the time of copying

[MIT License](https://github.com/0xpili/simplified-technical-english/blob/1e148d670cba46685ad2b4c3f2354a637a7fdbbe/LICENSE),
Copyright (c) 2026 0xpili. The full text is in [`LICENSE`](LICENSE), copied
unchanged.

The MIT license covers the skill's text and scripts. It does not cover the
ASD-STE100 vocabulary in `references/word-list.md`. That vocabulary belongs to
ASD (AeroSpace and Defence Industries Association of Europe), and
ASD-STE100 is a registered trademark of ASD. See [`NOTICE.md`](NOTICE.md) for
upstream's copyright and no-affiliation statement.

## Local modifications in both copies

Both copies are agent-neutral and tuned for software and infrastructure
documentation. Changes from the upstream files:

- `README.md`: agent-neutral installation instructions, local style priorities,
  and an accurate description of checker behavior and limitations.
- `SKILL.md`: software domain vocabulary, technical names and verbs, technical
  "-ing" terms, system-behavior passives, and official names exempt from plain
  noun-cluster limits. Gate-keeping language is removed. Short artifacts get
  the spirit of the skill without sentence limits. Meaning preservation,
  in-place definitions, and connected explanations take priority over brevity.
  Procedures retain a 25-word limit, descriptions use a 30-word guide, and
  modal verbs preserve recommendations, uncertainty, and conditional outcomes.
  Review meaning and readability before mechanical style.
- `references/writing-rules.md`: local notes explain the relaxed vocabulary,
  grammar, length, paragraph, and meaning-preservation rules. The upstream
  rule text remains for reference, with local notes taking precedence.
- `references/substitutions.md`: a note that the approved word list is a
  preference in software text, and Part 4 on gate-keeping words to remove.
- `examples/before-after.md`: software examples, a developed GB200 network
  explanation, conditional recovery behavior, and a compact procedure.
  Earlier examples no longer add unsupported details or strengthen claims.
- `scripts/ste_check.py`: procedural length errors above 25 words, descriptive
  length warnings above 30, contextual modal warnings, software "-ing" terms,
  common "-ing" nouns, gate-keeping checks, and wrapped list-item support.
  Vocabulary and result messages reflect contextual review and tool limits.
- `tests/test_ste_check.py`: standard-library regression checks for length
  boundaries, contextual modals, retained style errors, and ignored code.
- `references/word-list.md`, `NOTICE.md`, `LICENSE`, `.gitignore`: unchanged.

## Changelog

### 2026-12-01 — Follow-up from the GPU checkpointing review

- Required conditions and evidence limits to survive in headings, tables,
  quick summaries, and cleanup instructions. A short entry must not imply a
  broader support or recovery guarantee than the detailed explanation.
- Made attempted actions, intermediate workflow states, and confirmed outcomes
  distinct. This addresses cleanup attempts and CUDA lock-state descriptions
  that otherwise sound like completed recovery guarantees.
- Added an explicit before/after comparison of protected literals, including
  inline diagnostics and expected output as well as fenced code. The checkpoint
  tutorial review caught punctuation changes in inline output even though all
  fenced examples were unchanged. Verified technical corrections need a reason.
- Aligned the reference note with these checks and applied the refinements to
  both maintained copies. These are targeted review instructions rather than
  additional word-count limits or document-length requirements.

### 2026-11-30 — Preserve detail and explain relationships

- Prioritized accuracy, necessary detail, and cohesive explanations over brevity.
  Rewrites retain conditions, exceptions, quantities, uncertainty, and citations.
- Required essential unfamiliar terms to be explained in context. Acronym
  expansion or a link alone is no longer sufficient.
- Added guidance for paragraphs that explain how facts connect and why they
  matter, without requiring padding or a fixed paragraph formula. Formula
  explanations include their quantities, reasoning, and assumptions; this
  refinement came from reviewing the revised InfiniBand AllReduce example.
- Made 30 words a descriptive guideline rather than a hard limit. Kept the
  25-word procedural limit and direct instructions.
- Allowed modal verbs needed for uncertainty and conditional outcomes. Replaced
  the zero-error editing loop with meaning-first review and contextual diagnostics.
- Added an evidence-scope check: an available interface or advertised
  capability does not establish working or selected application behavior.
- Added a Markdown review step for heading links, navigation, and tables after
  structural edits. These refinements came from the InfiniBand KB review.
- Aligned the checker, README, and reference notes with these choices. Added
  regression checks for changed checker behavior.
- Corrected examples that invented details or strengthened possible outcomes.
  Added examples of connected network roles, explained recovery conditions,
  and a short procedure that retains its reason.
- Ported all earlier agents-copy improvements to the Claude copy, including
  the software vocabulary rules, gate-keeping checks, examples, checker changes,
  and agent-neutral installation instructions. Both copies now match.
- Replaced the obsolete claim that Claude stays pristine with shared maintenance
  instructions. Preserved the upstream commit, license, and copyright notices.

### 2026-11-28 — Initial software-documentation tuning

- Created the agent-neutral `.agents` fork with software domain vocabulary,
  25/30-word limits, descriptive "should" and "may", technical "-ing" terms,
  system-behavior passives, and official names exempt from noun-cluster limits.
- Added gate-keeping guidance and checks, short-artifact exceptions, a software
  example, and support for wrapped list items in the checker.
- Kept the Claude copy at its original vendored version at that time.

### 2026-11-25 — Initial vendoring

- Copied the upstream skill into `.claude/skills` at the commit listed above
  and recorded its source and license.

## Updating

Fetch a new upstream revision into a temporary comparison directory. Compare it
with the pinned revision, retain the local tuning listed here, and integrate
relevant changes into both maintained copies. Neither copy is an upstream
staging area. Update the pinned commit, dates, modification list, and changelog.
Check upstream's `LICENSE` and `NOTICE.md` before changing those files.

Run the skill validator and `python3 -m unittest discover -s tests` for each
copy. Compare the directories to confirm that the maintained files match.
Review realistic rewritten passages for meaning and flow as well as checker
results. Do not judge readability from word counts or checker scores alone.
