# Replacements and technical categories

This file has four parts:

- Part 1: replacements for frequent unapproved words
- Part 2: the 19 categories of technical names
- Part 3: the 4 categories of technical verbs.
- Part 4: gate-keeping words to remove

Note for software text: the approved word list is a preference, not a limit.
Domain vocabulary counts as technical names. Do not paraphrase an official
name, and do not replace a domain verb ("restart", "deploy", "snapshot") with
a weak approved phrase ("do a restart of") when the domain verb is clearer.

## Part 1: Replacements for frequent unapproved words

The official dictionary gives one or more approved replacements for each unapproved word.
This table gives frequent replacements. The replacement must keep the meaning of the sentence.
If a word-for-word replacement changes the meaning, use a different construction (rule 9.1).

| Unapproved | Approved replacement |
|---|---|
| about (approximately) | approximately |
| acceptable | permitted |
| accomplish, carry out, conduct, perform | do |
| activate | start, energize |
| additional | more |
| aid (verb) | help |
| assure, ensure, verify | make sure that |
| begin, commence, initiate | start |
| below (a value) | less than |
| above (a value) | more than |
| check (verb) | do a check of, examine, make sure that |
| damage (verb) | cause damage to |
| depending on | if, as a function of |
| detect (in a procedure) | find |
| determine | calculate, find |
| enough | sufficient |
| exactly | accurately |
| extend to | be applicable to |
| finish | complete, stop |
| follow (obey) | obey |
| following (adjective) | that follows |
| give off | release |
| goes down | decreases |
| goes up | increases |
| help (noun) | aid |
| however | but |
| in order to | to |
| just (only) | only |
| main | primary |
| maintain | keep, hold |
| may, might | can |
| observe (see) | look at, examine |
| obtain | get |
| put out (a fire) | extinguish |
| prior to | before |
| require | be necessary, must |
| see (make sure) | make sure that |
| shall, should | must |
| simultaneously | at the same time |
| technique | method |
| test (verb) | do a test of |
| turn (change state) | become, change to |
| use up | use all of |
| utilize | use |
| wear (verb) | put on, use |
| whilst | while |
| within | in |
| would | will, can, or remove it |

NOTE: The official dictionary is the authority for replacements.
If you have the official specification, use its ALTERNATIVES column.

## Part 2: The 19 categories of technical names (rule 1.5)

You can use a word as a noun or an adjective when it is in one of these categories:

1. Names in the official parts information. Examples: bolt, filter, switch.
2. Names of vehicles or machines, and locations on them. Examples: aircraft, cabin, wing.
3. Names of tools and support equipment. Examples: clamp, gauge, torque wrench.
4. Names of materials, consumables, and unwanted material. Examples: grease, sealant, dust.
5. Names of facilities and infrastructure. Examples: hangar, dock, building.
6. Names of systems, components, circuits, and their functions. Examples: pump, latch, standby mode.
7. Mathematical, scientific, and engineering terms. Examples: diameter, voltage, torque.
8. Navigation and geographic terms. Examples: altitude, north, France.
9. Numbers, units of measurement, and time. Examples: 92, kilogram, winter.
10. Quoted text from placards, labels, signs, and displays. Examples: the EXIT sign, the ON position.
11. Names of persons, groups, or organizations. Examples: captain, crew, manufacturer, FAA.
12. Parts of the body. Examples: hand, eyes, skin.
13. Common personal effects. Examples: clothing, footwear, matches.
14. Medical terms. Examples: allergy, dizziness, headache.
15. Names of official documents and parts of documentation. Examples: chapter, figure, Service Bulletin.
16. Environmental and operational conditions. Examples: rain, ice, turbulence.
17. Colors. Examples: red, orange, magenta.
18. Damage terms. Examples: crack, corrosion, dent.
19. Information technology and telephony terms. Examples: database, cursor, laptop, e-mail, file.

Rules for technical names:

- Do not use a technical name as a verb (rule 1.7).
- Use the official nomenclature of your project (rule 1.8).
- Use one name for one item (rule 1.11).
- Do not use slang or jargon (rule 1.10).

## Part 3: The 4 categories of technical verbs (rule 1.12)

You can use a verb when it is in one of these categories and no approved verb is sufficient:

1. Manufacturing processes. Examples: drill, ream, rivet, weld, solder, anneal, polish, cast.
2. Computer processes and applications. Examples: click, copy, paste, delete, save, scroll, download, install, reboot.
3. Description verbs, only in descriptive text. Do not use them in procedures. Examples: detect, emit, radiate, comply with, supersede.
4. Operational verbs, only in an operational context. Examples: fly, land, taxi, navigate, hover, brief.

Rules for technical verbs:

- Use an approved verb if one is available. Write "find", not "detect", in a procedure.
- Do not use a technical verb as a noun (rule 1.13).
- The past participle of a technical verb is permitted as an adjective. Example: "the reamed hole".

## Part 4: Gate-keeping words to remove

Gate-keeping language talks down to the reader, or hides the real instruction
behind an attitude. Remove these words. They do not help the reader.

| Word or phrase | What to do |
|---|---|
| simply, just, merely | Remove it. Write the instruction without it. |
| obviously, clearly, of course | Remove it. If the point is not obvious, explain it. |
| trivial, trivially, easy | Remove it. Say what the reader does, not how it feels. |
| as everyone knows, needless to say | Remove it. |
| it goes without saying | Remove it. |
| no problem, don't worry | Remove it. State the facts. |
| easy as XYZ, in a few simple steps | Remove it. Give the real steps. |
| (for) dummies, (for) n00bs, guru, wizard | Remove it. Name the audience in plain words, or name no audience. |
| Unfortunately, sadly | Remove it or state the fact directly. |
| Warning: this is complicated | Remove it. Divide the text until it is not complicated. |

The correct text keeps the full instruction and no attitude:

- Gate-keeping: "Simply run `make images` and you're done."
- Correct: "Run `make images`."

The same rule applies to error messages and release notes. A message that
blames the user ("you failed to...") is gate-keeping. Write what happened and
what to do next: "The key `operator: false` is not compatible with this
profile. Remove the key or select a different profile."
