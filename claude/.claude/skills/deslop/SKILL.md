---
name: deslop
description: Edit my draft text for clarity, brevity, and a human tone, and remove AI writing patterns. Use when I ask to "deslop" or "unslop" text, to "tighten", "trim", or "clean up" a draft, to check whether something "sounds like AI", or to edit an MR description, MR or issue comment, issue body, Slack post, or doc draft before I post it.
---

# Deslop

Edit a draft so that it is clear, short, and sounds like a person wrote it.

## Input

Find the draft in this order:

1. Text that I pasted or quoted in my message.
2. A file path that I gave. Edit that file in place.
3. An MR description or note that I named. Read it with the `glab` skill. Do not post the edit; give it to me.
4. The last draft that you wrote in this conversation.

If no draft is clear, ask me which text to edit.

## Find the text type

Identify the text type before you edit. The type sets the length target.

| Type | Target |
|---|---|
| MR or issue comment | Point in the first sentence. Usually 1-4 sentences before any `<details>` block. |
| MR description | Problem, change, and how to test. No section that only repeats the diff. |
| Issue body | Problem, impact, and proposal. Facts before opinions. |
| Slack post | 1-3 sentences. No headers. |
| Docs | Follow the GitLab documentation style guide. |

## Rules, in priority order

When two rules conflict, the rule that is higher in the list wins.

1. **Keep the meaning.** Do not add, remove, or change facts, claims, numbers, or conditions. If a sentence is ambiguous, ask me what it means. Do not guess.
2. **Do not change these items:**
   - Code, commands, identifiers, file paths, URLs, and links
   - Quoted text
   - Conventional Comments labels and decorations, such as `**suggestion (non-blocking):**`
   - Markdown structure that has a function, such as lists of steps, tables, and `<details>` blocks
   - The layout from AGENTS.md: the point first, and the justification in a `<details>` block
3. **Clarity (ASD-STE100).** Apply these rules:
   - Write at most 20 words in an instruction sentence and at most 25 words in a descriptive sentence.
   - Write one instruction in each sentence.
   - Use the active voice.
   - Keep articles ("the", "a") and use "that" for relative clauses.
   - Use one word for one meaning. Do not change between synonyms.
   - Use simple words: "use", not "utilize"; "start", not "commence"; "help", not "facilitate".
   - Use the imperative for instructions.
4. **Brevity.** Omit needless words. Remove sentences that repeat other sentences or the context the reader already has.
5. **Human tone.** Remove these AI patterns:
   - Openers and closers: "Great question", "I hope this helps", a final summary sentence that repeats the text.
   - Filler and hedges: "it's worth noting", "importantly", "essentially", "it should be noted", "arguably".
   - Inflated words: "delve", "robust", "leverage", "seamless", "crucial", "comprehensive", "landscape", "streamline".
   - "Not X, but Y" constructions that set up a contrast nobody made.
   - Lists of three that exist only for rhythm.
   - Too many em dashes. Use a full stop, a comma, or parentheses.
   - Bold labels at the start of bullets, and headers, in text that is shorter than about 150 words.
   - Emoji, unless I used them.
   - Bullet lists for content that reads better as one or two sentences.

   If STE and a natural tone conflict, use STE, but do not make the text sound like a manual when it is a chat message.

## Output

1. The edited text, ready to paste, in a fenced block if it contains Markdown.
2. At most 5 bullets about the important changes. Do not list every small change.
3. Questions about ambiguous sentences, if you have any.

If the draft is already good, say so. Do not make changes only to show that you made changes.

## Examples

**Before:**

> Great catch! It's worth noting that this approach could potentially lead to some performance issues — especially when dealing with large datasets. You might want to consider leveraging a batched query instead, which would be a more robust solution.

**After:**

> **suggestion (performance):** Use `each_batch` here. This query loads all rows into memory, which is slow on large tables.

**Before:**

> This MR introduces a comprehensive update to the webhook delivery logging functionality. It not only adds a new toggle, but also ensures that the existing behaviour is seamlessly preserved for all existing hooks.

**After:**

> Add a setting to turn off delivery logging for a webhook. Existing hooks keep their current behaviour.
