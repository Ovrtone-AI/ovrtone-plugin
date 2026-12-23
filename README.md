# Ovrtone - AI Humanizer

Make your AI generate human-like text. Use it for blog posts, emails, newsletters, docs and social posts to make them sound like a person wrote them.

Ovrtone makes your AI write like a person. It runs its own rewrite model, trained on human writing. Ask your AI for a blog post, an email or a product update, and it comes back in plain, natural language without the robotic feel of a chatbot.

## What you can use it for

- **Blog posts and articles.** Publish posts that sound like you wrote them. Ovrtone strips out stock AI phrases and splits long, comma-heavy sentences into shorter ones.
- **Emails and newsletters.** Send emails that sound like they came from a person. Pick a casual or professional tone, and Ovrtone adjusts the wording to match.
- **Docs and tutorials.** Write docs and tutorials that are easy to follow. Ovrtone turns dense paragraphs into short, clear sentences and leaves your commands and code as they are.
- **Product updates and launch notes.** Announce what you shipped without the hype. Your AI drafts the update in plain words that sound like your team wrote it.
- **LinkedIn posts and landing pages.** Turn rough notes into posts and page copy that sound natural and don't read like AI wrote them.

## Try asking

> Write a blog post about our new pricing page with Ovrtone so it sounds like a person wrote it.

> Rewrite this newsletter with Ovrtone in a casual tone.

> Run this tutorial through Ovrtone so it's easier to follow.

> Turn these notes into a LinkedIn post that doesn't sound like AI.

## What's included

**Ovrtone skill.** Tells your AI when to use Ovrtone and what to send it.

**Ovrtone connector.** Connects your AI to Ovrtone's rewrite model at https://api.ovrtone.xyz/mcp. Its tools rewrite a whole draft at once, check whether the model is ready, and show your remaining credits.

## How it works

Two models work on your text. Claude takes out the AI writing patterns, using the [blader/humanizer](https://github.com/blader/humanizer) skill. Ovrtone's own model, trained on human writing, suggests another wording for each paragraph. Claude then writes the final version from the best of both and checks it against your original.

## What you need

An Ovrtone account and a monthly plan from [ovrtone.xyz](https://ovrtone.xyz). You sign in with Google, GitHub or an email link the first time your AI connects to Ovrtone. One credit covers one word sent. If a rewrite fails, its credits are refunded.

## Privacy

Ovrtone saves each rewrite's input and output to your history so you can look back at them, and you can delete any of them. Text is never logged or sent to analytics. See the [privacy policy](https://ovrtone.xyz/privacy) and [terms](https://ovrtone.xyz/terms).

## Support

Email hello@ovrtone.xyz.

## Submitting to OpenAI

`plugin.json` and `mcp.json` at the root are for ChatGPT and Codex. `.claude-plugin/` and `.mcp.json` are for Claude. Both use the same skill. Run `scripts/build-openai-zip.sh` and upload the ZIP it makes, not the whole repo.
