#!/usr/bin/env python3
"""ste_check.py - a check tool for Simplified Technical English (tuned copy).

This tool finds violations of the STE writing rules in text or Markdown.
It uses only the Python standard library.
This copy is tuned for software and infrastructure documentation:
the sentence limit is 25 words in procedures, while descriptive sentences
over 30 words prompt review. Modal verbs that need context give warnings,
and gate-keeping words are errors. Diagnostics cannot assess completeness
or paragraph coherence. Preserve meaning when you resolve them.

Usage:
    python3 ste_check.py [--mode procedural|descriptive|mixed] FILE...
    cat draft.txt | python3 ste_check.py --mode procedural

The tool ignores code blocks, inline code, URLs, and YAML frontmatter.
Exit code 0 = no errors. Exit code 1 = one or more errors.
"""

import argparse
import re
import sys
from pathlib import Path

# ---------------------------------------------------------------- constants

# Rule 3.5: the "-ing" words approved in the STE dictionary.
ING_APPROVED = {
    "mating", "missing", "remaining",          # adjectives
    "lighting", "opening", "routing", "servicing",  # nouns
    "during",                                  # preposition
}

# Local tuning: "-ing" words that are software technical names. Permitted
# without a warning when they are part of a domain term.
ING_SOFTWARE = {
    "balancing", "billing", "computing", "engineering", "limiting",
    "logging", "monitoring", "networking", "provisioning", "scheduling",
    "testing",
}

# Words that end in "ing" where "ing" is not a verb suffix.
# Local tuning: also common "-ing" nouns of software documentation.
ING_NOT_SUFFIX = {
    "ring", "spring", "string", "king", "thing", "wing", "sing",
    "bring", "sting", "swing", "nothing", "anything", "everything",
    "something", "bearing", "ceiling", "morning", "evening",
    "cabling", "piping", "wiring",
    "gate-keeping", "keeping", "marketing", "meaning", "spelling",
    "tuning", "warning", "writing",
}

# Rule 3.2 and the dictionary: approved helping verbs are CAN, MUST, WILL.
# Local tuning: keep uncertainty and conditional outcomes. These modals
# prompt a contextual review, rather than replacement with a stronger claim.
BANNED_MODALS = {"shall", "ought"}
WARNED_MODALS = {"should", "may", "might", "could", "would"}

# Local tuning: gate-keeping language. These words talk down to the reader.
GATEKEEPING = re.compile(
    r"\b(?:simply|obviously|trivially|needless to say|of course|"
    r"as everyone knows|it goes without saying)\b",
    re.IGNORECASE,
)
GATEKEEPING_JUST = re.compile(r"\bjust\b", re.IGNORECASE)

CONTRACTION = re.compile(
    r"\b\w+n't\b|\b\w+'(?:re|ll|ve|m)\b|"
    r"\b(?:it|that|there|what|let|who|here|he|she)'s\b",
    re.IGNORECASE,
)

HAVE_PARTICIPLE = re.compile(
    r"\b(?:has|have|had)\s+(?:been|\w+ed|done|made|gone|put|set|cut|kept|held|"
    r"taken|given|found|left|lost|meant|sent|shown|told|built|become|begun|"
    r"broken|brought|come|fallen|felt|got|gotten|grown|known|read|run|seen|"
    r"spoken|thrown|worn|written)\b",
    re.IGNORECASE,
)

COMPLEX_PASSIVE = re.compile(
    r"\b(?:can|will|must|could|would|should|may|might|shall)\s+"
    r"(?:not\s+)?be\s+\w+(?:ed|en)\b|"
    r"\b(?:is|are|was|were)\s+to\s+be\s+\w+(?:ed|en)\b",
    re.IGNORECASE,
)

PASSIVE_BY = re.compile(
    r"\b(?:is|are|was|were|be|been|being)\s+(?:\w+\s+)?\w+(?:ed|en)\s+by\b",
    re.IGNORECASE,
)

BE_ING = re.compile(
    r"\b(?:is|are|was|were|be|been|am)\s+\w+ing\b", re.IGNORECASE
)

SENT_SPLIT = re.compile(r"(?<=[.!?:])\s+")
WORDISH = re.compile(r"[A-Za-z0-9'&/’-]+")

# Local tuning: 25 words is a procedural limit, 30 a descriptive guideline.
LIMITS = {"procedural": 25, "descriptive": 30, "mixed": 30}


# ---------------------------------------------------------------- helpers

def strip_markdown(text):
    """Remove parts of the text that the STE rules do not control."""
    text = re.sub(r"^---\n.*?\n---\n", "", text, flags=re.DOTALL)   # frontmatter
    text = re.sub(r"```.*?```", " ", text, flags=re.DOTALL)          # code blocks
    text = re.sub(r"`[^`\n]+`", " CODE ", text)                      # inline code
    text = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", text)             # links
    text = re.sub(r"https?://\S+", " URL ", text)                    # bare URLs
    text = re.sub(r"^>.*$", " ", text, flags=re.MULTILINE)           # block quotes
    # quoted text counts as one word and is not controlled (rule 8.6)
    text = re.sub(r"\"[^\"\n]*\"|“[^”\n]*”", " QUOTED ", text)
    return text


def count_words(sentence):
    """Count words with the STE conventions of section 8.

    A number, an identifier, a hyphenated group, and text in
    parentheses each count as one word.
    """
    s = re.sub(r"\([^)]*\)", " PAREN ", sentence)   # rule 8.5
    s = re.sub(r"\*\*|\*|__|_|#+", " ", s)          # markdown marks
    tokens = WORDISH.findall(s)                     # hyphenated group = 1 (rule 8.7)
    return len(tokens)


def iter_sentences(block):
    """Divide a text block into sentences."""
    for part in SENT_SPLIT.split(block):
        part = part.strip()
        if part and WORDISH.search(part):
            yield part


def load_word_list(path):
    """Read word-list.md and return the set of approved word forms."""
    approved = set()
    line_re = re.compile(r"^([A-Z][A-Z' -]*[A-Z])\s+\((\w+(?:, \w+)*)\)(?:\s+\[(.*)\])?")
    for line in Path(path).read_text(encoding="utf-8").splitlines():
        m = line_re.match(line)
        if not m:
            continue
        head, _pos, forms = m.groups()
        for w in head.split():
            approved.add(w.lower())
        if forms:
            for f in forms.split(","):
                for w in f.strip().split():
                    approved.add(w.lower())
        # plurals of nouns (rule: plural of a countable noun is approved)
        if "(n)" in line:
            word = head.lower()
            approved.add(word + "s")
            if word.endswith(("s", "x", "ch", "sh")):
                approved.add(word + "es")
            if word.endswith("y") and word[-2:-1] not in "aeiou":
                approved.add(word[:-1] + "ies")
    return approved


# ---------------------------------------------------------------- checks

class Report:
    def __init__(self):
        self.errors = []
        self.warnings = []
        self.unknown = {}

    def error(self, loc, rule, msg):
        self.errors.append((loc, rule, msg))

    def warn(self, loc, rule, msg):
        self.warnings.append((loc, rule, msg))


def check_sentence(sent, mode, report, loc):
    limit = LIMITS[mode]
    n = count_words(sent)
    head = sent if len(sent) <= 60 else sent[:57] + "..."
    if mode == "procedural" and n > limit:
        report.error(loc, "5.1", f"sentence has {n} words (max {limit}): \"{head}\"")
    elif n > LIMITS["descriptive"]:
        report.warn(
            loc, "6.3", f"sentence has {n} words (guide 30): \"{head}\". "
            "Review clarity without removing context or qualifications. "
            "If this is an instruction, the limit is 25 words.",
        )
    elif mode == "mixed" and n > LIMITS["procedural"]:
        report.warn(loc, "5.1", f"sentence has {n} words (max 25 if procedural): \"{head}\"")

    if ";" in sent:
        report.error(loc, "8.1", f"semicolon found: \"{head}\". Write two sentences.")

    m = CONTRACTION.search(sent)
    if m:
        report.error(loc, "4.2", f"contraction \"{m.group(0)}\": write the full words.")

    m = GATEKEEPING.search(sent)
    if m:
        report.error(
            loc, "substitutions.md Part 4",
            f"gate-keeping word \"{m.group(0)}\": remove it. Write the instruction without the attitude.",
        )

    m = GATEKEEPING_JUST.search(sent)
    if m:
        report.warn(
            loc, "substitutions.md Part 4",
            f"\"just\": remove it, or write \"only\" when you mean \"only\".",
        )

    m = HAVE_PARTICIPLE.search(sent)
    if m:
        report.error(loc, "3.4", f"helping verb structure \"{m.group(0)}\": use the simple past tense.")

    m = COMPLEX_PASSIVE.search(sent)
    if m:
        report.error(loc, "3.4", f"complex passive \"{m.group(0)}\": make the sentence active.")

    m = PASSIVE_BY.search(sent)
    if m:
        report.error(loc, "3.6", f"passive voice \"{m.group(0)}\": make the agent the subject.")

    m = BE_ING.search(sent)
    if m:
        tail = m.group(0).split()[-1].lower()
        if tail not in ING_APPROVED:
            report.error(loc, "3.5", f"progressive form \"{m.group(0)}\": use a simple tense.")

    for word in re.findall(r"[A-Za-z-]+", sent):
        lw = word.lower()
        if lw in BANNED_MODALS:
            report.error(
                loc, "3.2",
                f"\"{word}\": state the requirement or recommendation in plain "
                "language without changing its force.",
            )
        elif lw in WARNED_MODALS:
            report.warn(
                loc, "3.2",
                f"\"{word}\": check permission, recommendation, uncertainty, or "
                "conditional meaning in context. Preserve the degree of certainty. "
                "In instructions, prefer an imperative without changing the requirement.",
            )
        elif lw.endswith("ing") and len(lw) > 4 and not word.isupper():
            if (lw not in ING_APPROVED and lw not in ING_SOFTWARE
                    and lw not in ING_NOT_SUFFIX):
                report.warn(
                    loc, "3.5",
                    f"\"{word}\": an \"-ing\" form is permitted only in a technical name.",
                )


def check_vocab(text, report, approved):
    for word in re.findall(r"[A-Za-z]+(?:-[A-Za-z]+)*", text):
        if word.isupper() or any(c.isupper() for c in word[1:]):
            continue  # acronym, identifier, or quoted text
        lw = word.lower()
        if lw in approved or lw in ING_APPROVED or len(lw) <= 1:
            continue
        if all(p in approved for p in lw.split("-") if p):
            continue
        report.unknown[lw] = report.unknown.get(lw, 0) + 1


def check_paragraph(par, mode, report, loc, approved):
    sents = list(iter_sentences(par))
    if len(sents) > 6:
        report.error(loc, "6.6", f"paragraph has {len(sents)} sentences (max 6).")
    for s in sents:
        check_sentence(s, mode, report, loc)
    if approved:
        check_vocab(par, report, approved)


def check_text(text, mode, report, name, approved):
    text = strip_markdown(text)
    paragraphs = re.split(r"\n\s*\n", text)
    for i, par in enumerate(paragraphs):
        par = par.strip()
        if not par or not WORDISH.search(par):
            continue
        # a heading or a table row is a title or quoted text (rule 8.6)
        if par.startswith("#") or par.startswith("|"):
            continue
        lines = par.splitlines()
        bullet = re.compile(r"\s*(?:[-*+]|\d+\.)\s")
        # Local tuning: a list item can wrap over more than one line. An
        # indented line after a bullet line is part of that item, not prose.
        items = []
        prose = []
        cur = None
        for l in lines:
            if bullet.match(l):
                if cur is not None:
                    items.append(cur)
                cur = l
            elif cur is not None and l[:1].isspace() and l.strip():
                cur = cur + " " + l.strip()
            elif l.strip():
                if cur is not None:
                    items.append(cur)
                    cur = None
                prose.append(l)
        if cur is not None:
            items.append(cur)
        # a list item counts as its own sentence (rule 8.4)
        for l in items:
            item = re.sub(r"^\s*(?:[-*+]|\d+\.)\s+", "", l)
            for s in iter_sentences(item):
                check_sentence(s, mode, report, f"{name}:list")
            if approved:
                check_vocab(item, report, approved)
        if prose:
            check_paragraph("\n".join(prose), mode, report, f"{name}:par{i + 1}", approved)


# ---------------------------------------------------------------- main

def main():
    ap = argparse.ArgumentParser(description="Check text against the STE writing rules.")
    ap.add_argument("files", nargs="*", help="files to check (default: stdin)")
    ap.add_argument("--mode", choices=["procedural", "descriptive", "mixed"],
                    default="mixed", help="text type (default: mixed)")
    ap.add_argument("--word-list", default=None,
                    help="path to word-list.md (default: ../references/word-list.md)")
    ap.add_argument("--no-vocab", action="store_true",
                    help="do not check words against the approved word list")
    args = ap.parse_args()

    approved = None
    if not args.no_vocab:
        wl = args.word_list
        if wl is None:
            default = Path(__file__).resolve().parent.parent / "references" / "word-list.md"
            wl = default if default.exists() else None
        if wl:
            approved = load_word_list(wl)

    report = Report()
    if args.files:
        for f in args.files:
            check_text(Path(f).read_text(encoding="utf-8"), args.mode, report, f, approved)
    else:
        check_text(sys.stdin.read(), args.mode, report, "stdin", approved)

    for loc, rule, msg in report.errors:
        print(f"ERROR   {loc} [rule {rule}] {msg}")
    for loc, rule, msg in report.warnings:
        print(f"WARNING {loc} [rule {rule}] {msg}")
    if report.unknown:
        words = sorted(report.unknown, key=report.unknown.get, reverse=True)
        print(f"\nCHECK   {len(words)} words are not in the approved word list.")
        print("        Review in context. Keep technical terms and the clearest plain words:")
        for chunk in [words[i:i + 10] for i in range(0, len(words), 10)]:
            print("        " + ", ".join(chunk))

    print(f"\nResult: {len(report.errors)} errors, {len(report.warnings)} warnings.")
    if not report.errors:
        print("No structural errors detected under the locally tuned rules.")
        print("Review warnings in context. This tool cannot assess accuracy, completeness, or coherence.")
    return 1 if report.errors else 0


if __name__ == "__main__":
    sys.exit(main())
