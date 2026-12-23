---
name: ovrtone
description: Rewrite prose so it reads like a careful person wrote it, using the Ovrtone connector. Use when the user asks to humanize, de-AI, polish or tighten writing, or to write an article, post, email or doc that should not sound AI-generated.
---

# Ovrtone

Ovrtone's `humanize` tool takes a whole text and returns the finished rewrite. It does the editing and checks the facts, so you don't need to edit before or after.

1. If the user wants something new, write the draft first. If they gave you text, use it as it is.
2. Call `humanize` once with the whole text, headings and lists included. Keep the Markdown. Don't split it into paragraphs.
   - `keep`: product names and terms that must stay word for word.
   - `instructions`: the writing style the user wants, in up to 4,000 characters. Include what they asked for, such as "casual" or "for new customers", and any style you already know from this conversation, their preferences or a style guide in the project. If they gave you a sample of their own writing, you can include part of it. Send only what describes the writing, nothing personal. Leave this out if you don't know their style, and don't make one up.
   - `tone`: `casual` or `professional`, only if the user asked for it.
3. If the result has a `job_id`, the rewrite is still running. Call `humanize_result` with that id until it returns the text. The first rewrite in a while can take a few minutes.
4. Give the user the returned text as it is. If they asked for a file, write it there. Don't report credits or list what changed unless they ask.

Text over 60,000 characters doesn't fit in one call. Split it at a heading and send each part.

If the connector isn't connected, the user is out of credits or the rewrite fails, say so in one line and offer to edit the text yourself.
