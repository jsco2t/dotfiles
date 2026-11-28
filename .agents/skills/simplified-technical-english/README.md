# Simplified Technical English skill

This skill makes an LLM write in Simplified Technical English (STE).
STE is a controlled language for technical documentation.
The specification ASD-STE100 gives the rules of STE and its dictionary.
The aerospace and defense industries use STE for their manuals.
Text in STE is clear, short, and easy to translate.

This copy is tuned for software and infrastructure documentation, and it has
no dependency on a specific agent or vendor. The relaxations are in the
section "Tuning for software documentation" in `SKILL.md`. `UPSTREAM.md` lists
every local modification.

The skill obeys the rules that it gives. This README is in STE.

## Example

Text before the change:

> Prior to commencing the installation, it should be ensured that all
> components have been thoroughly inspected for damage.

Text after the change:

> Before you start the installation, examine all the components for damage.

## Contents of this repository

| File | Function |
|---|---|
| `SKILL.md` | The primary instructions for the agent |
| `references/writing-rules.md` | The 53 writing rules, with examples |
| `references/word-list.md` | The 869 approved words |
| `references/substitutions.md` | Replacements for frequent unapproved words, and the gate-keeping words to remove |
| `examples/before-after.md` | Examples of text before and after the change |
| `scripts/ste_check.py` | A check tool for the STE rules |
| `NOTICE.md` | Copyright information |
| `UPSTREAM.md` | The upstream source and the local modifications |

## How to install the skill for any agent

1. Copy this folder into the skills folder of your agent (for example
   `~/.agents/skills/` or the location your agent reads).

2. Tell the agent to write or examine technical text in STE.
3. The agent finds the skill and obeys the rules.

This skill has no dependency on a specific agent, model, or vendor. Any agent
that reads Markdown skill files can use it.

## How to use the skill without a skills folder

1. Open `SKILL.md`. Copy its text into the system prompt of the agent.
2. If the agent accepts more text, add the text of `references/substitutions.md`.
3. For the best results, also add the text of `references/word-list.md`.
4. Tell the agent to write technical text.

## How to do a check of a text

Run the check tool on a file or on standard input:

    python3 scripts/ste_check.py --mode procedural draft.txt
    python3 scripts/ste_check.py --mode descriptive chapter.md

The tool finds these errors:

- Sentences that have too many words (25 words in procedural text, 30 words in descriptive text)
- Paragraphs that have more than six sentences
- Verb forms that are not approved, and the passive voice with "by"
- Semicolons, contractions, and helping verbs that are not approved
- Gate-keeping words, for example "simply" and "obviously"
- Words that are not in the approved word list.

In this copy, "should" and "may" give a warning, not an error. The tool asks
you to check that the meaning is exact.

The tool uses only Python 3. The tool shows each error and its rule number.

## Limits of the skill

The tool cannot find all the errors.
The tool cannot know if a word has its approved meaning.
A person who knows STE must also examine an important text.
This skill is not an official ASD document.
This skill cannot make sure that your text obeys the official specification fully.

## Source and copyright

The source of this skill is ASD-STE100 Issue 7 (2017).
ASD releases new issues of the specification.
You can get the specification free of charge from https://www.asd-ste100.org.
The dictionary of ASD-STE100 is the property of ASD. Refer to `NOTICE.md`.
The text of this skill and its scripts have the MIT license. Refer to `LICENSE`.
