---
name: ovrtone
description: Edit prose so it reads like a careful person wrote it, using the Ovrtone connector. Use when the user asks to humanize, de-AI, polish or tighten writing, or to write an article, post, email or doc that should not sound AI-generated.
---

# Ovrtone

Ovrtone's `humanize` tool runs a model trained on human writing. Its output is a suggestion, not the final text. It often merges sentences, swaps a precise word for a vaguer one, or drops a qualifier. You are the editor: you draft to the rules below, ask Ovrtone for alternative phrasing, and decide sentence by sentence what to keep.

Work in four steps. Show the user only the finished text, unless they ask how it was made.

## 1. Pre-edit the draft

Before calling Ovrtone, edit the text yourself so it already meets these rules. If you are writing from scratch, write to them from the start. Most of the final quality comes from this step.

- One idea per sentence. Aim for 12 to 20 words, never more than 25.
- Vary the length. A paragraph of nothing but short sentences reads choppy. Join two short sentences when they make one point ("Sharks keep ecosystems healthy by holding prey in check").
- At most two commas in a sentence. No semicolons. No em or en dashes.
- Paragraphs of three sentences or fewer for instructional writing; up to five for essays.
- Plain words the reader already uses. Explain a term the first time it appears.
- Concrete facts over adjectives: numbers, versions, timings, names, quoted errors.
- Remove the AI tells in `references/ai-tells.md`: "not X but Y", staged openers, one-line closers, forced triads, inflated significance, stock words, decorative bold.

Do not change the meaning while you do this. Keep every fact, qualifier, example and instruction (see step 3).

## 2. Ask Ovrtone for suggestions

1. Call `humanizer_status` at the start of a piece of writing. A cold model takes about 3 minutes, so keep working while it warms.
2. Call `humanize` with body paragraphs only, one per item, up to 20 at a time. Never send headings, lists, tables, code, quotes, UI labels or legal text. They gain nothing and cost credits.
3. Put product names, commands and key terms in `keep`. Write commands and file names in backticks.
4. If the result has a `job_id` and pending items, call `humanize_result` with that id later.

A `fix` note on an item means the suggestion dropped or added a fact. Treat that suggestion with extra care.

## 3. Edit, sentence by sentence

Compare each suggestion with your pre-edited paragraph, one sentence at a time. For every sentence, keep whichever version is clearer, or combine them. Ovrtone is most useful for natural phrasing and for splitting long sentences.

Take a phrasing from the suggestion only if all of these hold:

- **Same facts.** Every number, name, version, command, path and link is unchanged. No new fact appears, not even a plausible one.
- **Same qualifiers.** Words like every, each, only, also, can, may, might, usually, about, some, most, if, unless and by default stay. They carry meaning.
- **Same claim strength.** "Can also use" stays a possibility. "One requirement that trips people up" never becomes "only one requirement". "Or" does not become "and".
- **Same descriptive words.** Keep the author's specific adjectives and examples. "Remarkable creatures" does not become "successful vertebrate groups". Swap a word only for a clearly better one, never for a broader or different one.
- **Instructions stay instructions.** "Write down what a teammate needs" must not become "It contains what a teammate needs".
- **Not longer, not choppier.** No sentence over 25 words, and no new run-ons joined with ", which", ", and" or ", so". Don't let the suggestion merge your sentences into a long one, or chop one into fragments that lose a clause.
- **Same formatting and house style.** Markdown, links, bold, backticks, spelling and hyphenation ("open source") stay as the author wrote them.

If a suggestion fails any of these, keep your sentence. Returning a paragraph unchanged is a good result.

## 4. Final check

Read the finished text against the user's original once more:

- [ ] Same facts, numbers, names and commands
- [ ] Same qualifiers and scope words
- [ ] Same claims, no stronger or weaker
- [ ] Descriptive words and examples kept
- [ ] Instructions still instructions
- [ ] No sentence over 25 words, no new run-ons
- [ ] No stock words, no em dashes, none of the AI tells
- [ ] Formatting and house style unchanged
- [ ] Grammatical

Fix anything that fails. Then return the text. Don't report credits, diffs or which sentences came from Ovrtone.

## When Ovrtone is unavailable

If the connector isn't connected, the user has no credits, or the model errors, do steps 1 and 4 yourself and say in one line that Ovrtone wasn't used.
