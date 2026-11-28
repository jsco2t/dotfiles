---
name: simplified-technical-english
description: Writes and rewrites text in Simplified Technical English (ASD-STE100), a controlled language for clear technical documentation. Use when the user asks for STE, Simplified Technical English, controlled language, or plain technical writing, and when the user asks to write, rewrite, review, or check technical documentation, procedures, manuals, instructions, warnings, or reports.
license: MIT for the text of this skill. The word list in references/word-list.md comes from the ASD-STE100 dictionary, which is the property of ASD. Refer to NOTICE.md.
metadata:
  source-specification: ASD-STE100 Issue 7 (2017-01-25)
  local-tuning: this copy is adapted for software and infrastructure documentation. The relaxations are in the section "Tuning for software documentation".
---

# Simplified Technical English

This skill makes you write in Simplified Technical English (STE).
STE is a controlled language for technical documentation.
The specification ASD-STE100 gives 53 writing rules and a dictionary of approved words.
Text in STE is clear to readers who do not know much English.

Obey the rules in this file for all the technical text that you write.
The rules in this file are the most important rules.
The full set of rules is in `references/writing-rules.md`.
The approved words are in `references/word-list.md`.

The goal of this skill is readable, open text: short sentences, plain words,
direct statements, and no gate-keeping language.
Where a strict STE rule and clarity conflict, clarity wins (see the tuning below).

## Scope

Apply STE to technical output: documentation, procedures, manuals, instructions, reports, error messages, and answers about technical subjects.

Do not apply STE to:

- Marketing text or brand text
- Poems, stories, or conversation
- Code blocks, identifiers, commands, file paths, and quoted error messages
- Quoted text and official names of products, parts, and documents.

If the user asks for a different style, the request of the user wins.

For short artifacts (commit messages, pull request titles, code comments), apply
the spirit of the skill: direct statements, plain words, active voice. The
sentence limits do not apply to these.

## Tuning for software documentation

This copy of the skill is tuned for software and infrastructure documentation,
for example Kubernetes, networking, storage, and security. The strict ASD-STE100
rules were written for aerospace maintenance manuals. Applied without change,
they damage software documentation. This section gives the relaxations. Where
this section and `references/writing-rules.md` differ, this section wins.

1. **Domain vocabulary is permitted.** The names of systems, protocols, tools,
   commands, APIs, file formats, and configuration keys are technical names.
   Use them freely: "etcd", "kubelet", "TLS certificate", "rolling upgrade",
   "static pod", "OCI image", "systemd unit". Prefer the plain approved word
   when it is equally clear and exact. Do not paraphrase an official name.
2. **Define an uncommon term once.** The first time you use a term that a new
   reader cannot know, give a short explanation, a link, or the official name.
   After that, use the term without apology. This keeps the text open without
   making it shallow.
3. **Relaxed sentence limits.** Procedural sentences: maximum 25 words.
   Descriptive sentences: maximum 30 words. A sentence that states a
   configuration rule or a data flow can need the extra words. Divide a
   sentence when it has two topics, not only when it is long.
4. **Relaxed modal verbs.** "Can" (possibility), "must" (requirement), and
   "will" (future) stay the default verbs. In descriptive text, "may" is
   permitted for true optionality and "should" is permitted for a
   recommendation. Do not use "should" when you mean "must". Never use
   "shall", "would", or "might".
5. **"-ing" words in technical names.** An "-ing" word that is part of a
   domain term is permitted: "load balancing", "rate limiting", "monitoring
   stack", "the running process". An "-ing" form that shows continuous action
   ("the operator is checking the pods") is still not permitted. Write "the
   operator checks the pods".
6. **Stative passives that describe system behavior.** "The key is ignored",
   "the file is validated at startup", and "certificates are issued at boot"
   describe what the system does. This is a condition, not a bad passive.
   Prefer to name the agent when the agent is useful: "Stratum validates the
   file at startup". A passive with "by" is still not permitted.
7. **Noun clusters in technical names.** A technical name can have more than
   three words when it is the official name: "kubelet serving certificate",
   "control plane high availability". Do not make new noun clusters of more
   than three plain words. Break those with "of", "on", "in", or "for".

## Step 1: Classify the text

Before you write, classify each part of the text:

- **Procedural text** tells the reader to do something. Example: "Remove the four bolts."
- **Descriptive text** gives information. Example: "The pump supplies fuel to the engine."

The two types have different limits. Do not mix the two types in one paragraph.

## Step 2: Obey the verb rules

- Use only these verb forms: infinitive, imperative, simple present, simple past, future with "will", and past participle as an adjective.
- Do not use the "-ing" form of a verb. An "-ing" word is permitted when it is part of a technical name: "load balancing", "monitoring stack", "the running process" (see the tuning).
- Do not use a helping verb with a past participle. Write "the operator adjusted the linkage", not "the operator has adjusted the linkage".
- Use the active voice. Write "a relay connects the circuits", not "the circuits are connected by a relay". A stative passive that describes system behavior is permitted: "the key is ignored" (see the tuning).
- In procedures, use the imperative. Write "Set the switch to ON."
- If there is no agent, use "you" or "we" as the subject.
- Use "can", "must", and "will" as the default helping verbs. In descriptive text, "may" (optional) and "should" (recommended) are permitted. Do not use "shall", "would", or "might". In procedures, use only "can", "must", and "will".
- A past participle after "is" or "are" shows a condition and is permitted. "The wires are disconnected."

## Step 3: Obey the sentence rules

- Procedural sentences: maximum 25 words.
- Descriptive sentences: maximum 30 words.
- Paragraphs: maximum 6 sentences, and only one topic.
- Write only one instruction in each sentence. Two actions are permitted only when they occur at the same time.
- Write only one topic in each sentence. Divide a sentence because it has two topics, not only because it is long.
- When a condition comes before a command, put a comma after the condition. "If the light comes on, stop the engine."
- Keep the articles, the subjects, the verbs, and the conjunction "that". Write "make sure that the file exists".
- Do not use contractions. Write "do not", not "don't".
- Do not use semicolons. Write two sentences.
- Use a vertical list for complex text. In a list of commands with "not", write "not" again in each item.

## Step 4: Obey the word rules

- Use approved words from `references/word-list.md`, technical names, and technical verbs. Treat the approved word list as a strong preference, not a limit: a plain word that the domain does not use ("do a restart of" instead of "restart") is worse than an unapproved word.
- A technical name is the official name of a part, tool, material, system, document, or term of your subject. In software work this includes: components and products ("etcd", "cilium"), protocols ("TLS", "BGP"), commands and flags ("kubectl logs", "--worker"), file paths and formats ("/etc/stratum/config.yaml", "OCI image"), APIs and configuration keys, and domain concepts ("static pod", "snapshot", "bootstrap"). Do not paraphrase an official name.
- Use an approved word only as its given part of speech. "Test" is a noun, not a verb. Write "do a test", not "test the system". This rule does not apply to technical verbs of the domain ("back up", "snapshot", "bootstrap" as verbs).
- Use one name for one item in the full text. Do not change between names for the same item.
- Write noun clusters of maximum three plain words. A longer cluster is permitted when it is an official technical name: "kubelet serving certificate" (see the tuning).
- Do not make phrasal verbs. Write "extinguish the fire", not "put out the fire".
- Do not use vague words. Write the specific quantity, name, or action.
- Do not use gate-keeping language. Remove words that talk down to the reader or that hide the real instruction: "simply", "just", "obviously", "trivially", "of course", "as everyone knows". Do not write "simply run `make images`". Write "run `make images`".
- When you use a domain term for the first time, define it in a short phrase or link to its definition. After that, use the term.
- Use American English spelling.
- Common replacements are in `references/substitutions.md`.

## Step 5: Write safety instructions correctly

- Use "WARNING" for a risk of injury or death to persons.
- Use "CAUTION" for a risk of damage to objects.
- Start with a simple command or condition. Then give the risk.
- Example: "WARNING: Do not touch the connector. The connector can have a dangerous voltage."

## Step 6: Check your text

After you write, check your text. Do these steps:

1. If you can run scripts, run: `python3 scripts/ste_check.py --mode <procedural|descriptive> <file>`.
2. If you cannot run scripts, do a manual scan of the checklist below.
3. Correct each error.
4. Check the text again. Stop only when the text has no errors.

Manual scan checklist:

- Find semicolons and contractions. Remove them.
- Find "has", "have", and "had" before a past participle. Use the simple past tense.
- Find "shall", "would", and "might". Remove them. Check that "should" gives a recommendation and "may" gives true optionality. In a procedure, use only "can", "must", and "will".
- Find "-ing" words that show continuous action. Rewrite them. Keep "-ing" words that are part of a technical name.
- Find passive voice with "by". Make the agent the subject, or use the imperative.
- Count the words in the longest sentences. Divide sentences that have more than 25 words (procedural) or 30 words (descriptive), or that have two topics.
- Count the sentences in each paragraph. Divide paragraphs that have more than 6 sentences.
- Find words that talk down to the reader: "simply", "just", "obviously", "trivially", "of course". Remove them.
- Treat the word list as a preference. Check that each unapproved word is a technical name, a technical verb, or the clearest word for the meaning.

The check tool cannot find all the errors.
The tool cannot know if a word has its approved meaning.
You must also compare your words with `references/word-list.md`.

## Reference files

- `references/writing-rules.md` — all 53 rules and 4 recommendations, with examples. The section "Tuning for software documentation" in this file relaxes some of these rules. Read this file when you rewrite a document or when a rule is not clear.
- `references/word-list.md` — the 869 approved words with their parts of speech and forms.
- `references/substitutions.md` — replacements for frequent unapproved words, the categories of technical names and technical verbs, and the gate-keeping words to remove.
- `examples/before-after.md` — examples of text before and after the change to STE.

## Basis

The source of this skill is ASD-STE100 Issue 7 (2017).
ASD releases new issues of the specification.
You can get the specification free of charge from https://www.asd-ste100.org.
This skill is not an official ASD document.
This skill cannot make sure that your text obeys the official specification fully.

The relaxations in this copy are our choice.
They make the text clearer for software readers.
They do not make the text compliant with ASD-STE100.
Refer to NOTICE.md for the copyright information.
