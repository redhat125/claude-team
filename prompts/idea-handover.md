# Prompt: turn a chat into an idea file

Use this at the end of any chat where you discussed an idea. Copy everything in
the box, paste it into that same chat, and send it.

```text
Turn this whole conversation into a handover file for a development team that
has not seen it. Output one Markdown block and nothing else.

Use these headings: Problem and who has it / What they do today / What I want to
build / Decisions already made, with reasons / Options rejected, with reasons /
Must have in version 1 / Not now / Limits (time, money, technology, platforms,
languages) / How I will know it works / Facts found, with links / Open
questions.

Rules:
- Under Decisions, include only what I clearly agreed to. Put your own
  suggestions that I did not confirm under Open questions, marked SUGGESTION.
- Keep exact names, numbers, prices and wording I chose.
- Mark anything unverified as UNVERIFIED.
- Do not add new ideas.
```

Then:

1. Read the answer. Correct anything that is wrong.
2. Save it in your project as `docs/ideas/<short-name>.md`, for example
   `docs/ideas/book-lender.md`.
