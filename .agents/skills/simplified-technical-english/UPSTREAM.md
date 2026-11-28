# Upstream

This skill is a modified fork of a third-party skill. It was copied from the
pristine vendored copy in `.claude/skills/simplified-technical-english`
(same commit as below) and then adapted. The `.claude` copy stays
byte-identical to upstream. This `.agents` copy is the tuned version.

| | |
|---|---|
| Source repository | https://github.com/0xpili/simplified-technical-english |
| Author | 0xpili |
| Commit copied | [`1e148d670cba46685ad2b4c3f2354a637a7fdbbe`](https://github.com/0xpili/simplified-technical-english/tree/1e148d670cba46685ad2b4c3f2354a637a7fdbbe) (branch `main`, committed 2026-08-16) |
| Date copied | 2026-11-28 |
| Local modifications | Yes. See the list below. |

## License at the time of copying

[MIT License](https://github.com/0xpili/simplified-technical-english/blob/1e148d670cba46685ad2b4c3f2354a637a7fdbbe/LICENSE),
Copyright (c) 2026 0xpili. The full text is in [`LICENSE`](LICENSE), copied
unchanged.

The MIT license covers the skill's text and scripts. It does not cover the
ASD-STE100 vocabulary in `references/word-list.md`. That vocabulary belongs to
ASD (AeroSpace and Defence Industries Association of Europe), and
ASD-STE100 is a registered trademark of ASD. See [`NOTICE.md`](NOTICE.md) for
upstream's copyright and no-affiliation statement.

## Local modifications in this copy

This copy is agent-neutral and tuned for software and infrastructure
documentation (for example the Stratum Kubernetes work). Changes from the
upstream files:

- `README.md`: the "install for Claude" section is now "install for any
  agent"; no vendor, path, or command is Claude-specific.
- `SKILL.md`: new section "Tuning for software documentation"; relaxed
  sentence limits (25 procedural, 30 descriptive); relaxed modal verbs
  ("should" and "may" permitted in descriptive text); "-ing" words permitted
  in software technical names; stative passives that describe system behavior
  permitted; domain vocabulary treated as technical names; a rule against
  gate-keeping language; short artifacts (commits, comments) get the spirit,
  not the limits.
- `references/writing-rules.md`: a "Local tuning of this copy" note, and
  "Local tuning" notes on the affected rules (1.1, 2.1, 3.2, 3.5, 3.6, 5.1,
  6.3). The rule text itself is unchanged upstream text.
- `references/substitutions.md`: new Part 4 "Gate-keeping words to remove",
  and a note that the approved word list is a preference, not a limit, in
  software text.
- `examples/before-after.md`: new Example 6 (software documentation with
  domain terms).
- `scripts/ste_check.py`: sentence limits 25/30; "should" and "may" are
  warnings, not errors; a small set of software "-ing" nouns is approved;
  more ordinary "-ing" nouns ("warning", "meaning", "tuning", and similar)
  no longer give a warning; new gate-keeping word checks ("simply",
  "obviously", "trivially", "of course", and similar give errors; "just"
  gives a warning); a wrapped list item (an item over more than one line)
  is now one item, not one paragraph per continuation line.
- `word-list.md`, `NOTICE.md`, `LICENSE`, `.gitignore`: unchanged.

## Updating

To refresh from upstream, download the files at the new commit, overwrite the
pristine copy in `.claude/skills/simplified-technical-english` first, then
re-apply the local modifications above to this copy and update the commit,
date, and license section. Check upstream's `LICENSE` and `NOTICE.md` for
changes before you overwrite them.
