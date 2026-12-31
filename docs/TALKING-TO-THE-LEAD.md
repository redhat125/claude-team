# Talking to the lead

Talk to it like a person who works for you. Type at any time, also from your phone.
It reads your message when its current step ends, and work that is not affected
carries on.

## Things you can say

| You want to | Say, for example | What it does |
|---|---|---|
| Ask something | `Which database are we using?` | Answers in a line. Work carries on. |
| Have something checked | `Would this cope with 50,000 books?` | Sends an agent to look, and comes back with proof |
| Think aloud | `What if members could write reviews?` | Gives its view and saves the idea. Builds nothing. |
| Change something | `A book can have several copies` | Says what it costs first, and holds only the affected part |
| Pause | `Wait` or `Stop` | Stops, keeps the work, says what is half done |
| Get help choosing | `Ask the advisor` | Gets an independent opinion and shows you both. No explanation needed. |
| Choose later | `I'll decide later` | Writes it down and says when it will be needed |
| Know what waits for you | `What do I need to do?` | A short list, in the right order |
| Disagree | `No, do it my way` | Says its concern once, then does it |
| Get simpler words | `Explain that more simply` | Explains it again |
| Go away | `Going to bed, carry on` | Does all it can without you. It never merges or releases on its own. |

**A question with `/btw`.** Type `/btw` and your question for something the lead
already knows. The answer comes at once and does not disturb anything. It cannot
look anything up, so for a real check, just ask normally.

## The advisor

The advisor works for you, not for the team. The lead calls it by itself when a
decision affects users, money, data, privacy, scope or a release, or is hard to
undo. It also checks every plan. You can call it for anything else: a list of words,
a screen, a price, a message to customers. Type only `Ask the advisor`. It works out
what to check. It is not a yes, so nothing is approved until you say so.

It knows your users from "About this project" in your project's `CLAUDE.md`, about 10
lines that the lead writes and you agree to. If a line there is wrong, tell the lead:
every agent reads it. If the project is public, so is that page.

It does not hear what the lead would choose. You see both opinions, and first of all
whether they differ. The advisor cannot change files, and it can never say yes for
you.

Both are Claude, so they can be wrong together. For a decision that is big and
cannot be undone, also ask a person who knows the subject.

## Passwords, keys and one-time codes

Never type one in the chat. When the team needs one:

1. The lead makes an empty file in the project's `secrets` folder and tells you its
   name and what it is for.
2. You fill it in, in a normal Terminal window, in one of two ways:
   - `./secret.sh fill mail-test-key`, then paste the value. It stays hidden.
   - Open the file, write the value, save it.
3. You tell the lead "done". It uses the value without seeing it. Claude Code shows
   you the command first and asks you to allow it. Read it, and check that the value
   goes where you expect.

Passwords and keys stay there for next time. One-time codes are deleted after one
use. The folder is on your computer only: git ignores it.

To see what is stored, without the values: `./secret.sh list`. To delete one:
`./secret.sh remove mail-test-key`.

**How safe is it?** It keeps values out of the chat, out of git and out of what the
agent normally reads. It is not a safe. A program on your computer can open the
files, and a command can send a value away, which is why you are asked first. Use
test keys where you can. The team never asks for bank, payment or personal email
passwords.

**You pasted one in the chat by mistake?** The chat keeps it. If it opens anything
real, change it.

## A page about you (optional)

The lead and the advisor give better advice when they know your goals, budget and
time. Copy [owner.template.md](../owner.template.md) and fill it in. Terminal:

```bash
mkdir -p ~/.claude/claude-team
cp ~/claude-team/owner.template.md ~/.claude/claude-team/owner.md
open -e ~/.claude/claude-team/owner.md
```

All your projects share this one file. It is private and outside every repo. The
agents may read it, and are told never to copy it into a project. Without it,
everything still works.
