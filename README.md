# Ovrtone

Ovrtone edits AI-sounding writing so it reads like a careful person wrote it. Every fact, number and name stays as it was.

This plugin bundles Ovrtone's rewrite model with a writing skill that tells Claude how to use it. Claude drafts to a short set of writing rules, asks Ovrtone for more natural phrasing, then goes through each sentence and keeps a suggestion only when it's clearer and says the same thing.

## What you can do

- **Clean up a draft before you publish it.** Blog posts, newsletters, docs pages, launch notes and emails come back with plainer words and no stock AI phrases.
- **Fix run-on sentences.** Long sentences full of commas get split into ones that are easy to read, aiming for 12 to 20 words each.
- **Keep technical details exact.** Commands, file names, version numbers, prices and links come through word for word. Ovrtone flags any rewrite that drops or invents one.
- **Keep your meaning.** Qualifiers like "usually", "can" and "every" stay put, and so do your descriptive words and examples. A claim never gets stronger or weaker than you wrote it.
- **Change the tone.** Ask for casual or professional and Ovrtone shifts the phrasing to match.
- **Write from scratch.** Ask Claude to write something that shouldn't sound machine-made, and it drafts to the same rules from the first line.

## Try asking

> Run the body paragraphs of this blog post through Ovrtone. Keep the headings as they are.

> These paragraphs are full of run-on sentences. Tighten them with Ovrtone and keep every number exactly as written.

> Write a short product update about our new pricing page, and make it sound like a person wrote it.

> Rewrite this investor update with Ovrtone in a professional tone.

## What's included

**Ovrtone skill.** The editing workflow. Claude edits the draft to the writing rules first, sends body paragraphs to Ovrtone, merges the suggestions sentence by sentence, and checks the result against your original before handing it back. You get the finished text, without a report on how it was made.

**Ovrtone connector.** Connects Claude to Ovrtone's rewrite model at https://api.ovrtone.xyz/mcp. Its tools rewrite up to 20 paragraphs at a time, check whether the model is ready, and show your remaining credits.

## How it works

Ovrtone's model was trained on human writing, and it's good at natural phrasing and at splitting long sentences. On its own it sometimes swaps a precise word for a vaguer one or drops a small qualifier. So every rewrite goes through two checks. Ovrtone's server compares it with your original and flags any fact that went missing or appeared from nowhere. Then Claude, following the skill, compares each sentence again and keeps your version wherever the rewrite is worse.

The writing rules come from editing a series of published software tutorials, where we tracked which rewrites people kept and which they threw out. The list of AI writing patterns to remove draws in part on [blader/humanizer](https://github.com/blader/humanizer).

## What you need

An Ovrtone account and a monthly plan from [ovrtone.xyz](https://ovrtone.xyz). You sign in with Google, GitHub or an email link the first time Claude connects to Ovrtone. One credit covers one word sent. If a rewrite falls back to your original, those words are refunded.

## Privacy

Ovrtone saves each rewrite's input and output to your history so you can look back at them, and you can delete any of them. Text is never logged or sent to analytics. See the [privacy policy](https://ovrtone.xyz/privacy) and [terms](https://ovrtone.xyz/terms).

## Support

Email hello@ovrtone.xyz.
