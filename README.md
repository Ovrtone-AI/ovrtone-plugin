# Ovrtone

Ovrtone makes AI-sounding prose read like a careful person wrote it, without losing a fact.

The plugin adds two things to Claude:

- **The Ovrtone connector.** It sends paragraphs to Ovrtone's rewrite model, which was trained on human writing, and checks every rewrite for dropped or invented facts.
- **The `ovrtone` skill.** It tells Claude how to use that model well. Claude first edits your draft to a short set of writing rules: short sentences, plain words, no dashes, every qualifier kept. Then it asks Ovrtone for alternative phrasing, and it goes through the result sentence by sentence. It keeps a suggestion only when that suggestion is clearer and says exactly the same thing.

The model's output is a suggestion, and Claude is the editor. That split is why the plugin does better than the connector alone. On its own, the model tends to merge sentences and swap a specific word for a vaguer one. With the skill, Claude catches those changes.

## Install

In Claude, add the plugin from the directory, or from this repository:

```
claude plugin marketplace add ovrtone-ai/ovrtone-plugin
claude plugin install ovrtone@ovrtone
```

The first time Claude calls Ovrtone, you'll sign in at ovrtone.xyz. Rewrites use credits from your Ovrtone plan, one credit per word sent.

## Use

Ask Claude to humanize, tighten or de-AI a piece of writing, or to write something that shouldn't sound machine-made. For example:

> Rewrite this blog intro with Ovrtone.

The skill runs on its own when a request fits. You get back the finished text, without a report on how it was made.

## What's in here

- `skills/ovrtone/SKILL.md`: the editing workflow and the review checklist
- `skills/ovrtone/references/ai-tells.md`: the patterns to remove, based in part on [blader/humanizer](https://github.com/blader/humanizer)
- `.mcp.json`: the Ovrtone connector at `https://api.ovrtone.xyz/mcp`

## Privacy

Ovrtone saves each rewrite's input and output so you can look back at them, and you can delete any of them. Text is never logged or sent to analytics. See the [privacy policy](https://ovrtone.xyz/privacy) and [terms](https://ovrtone.xyz/terms).

## Support

Email hello@ovrtone.xyz.
