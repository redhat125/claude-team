# The map

Everything the team can do, in two pictures. On a phone, tap a picture to make it
bigger.

## What do I type?

Find what you want on the left. Type the words in the middle.

![Map of the agent team: commands, things you can say, the specialists and the four decisions](images/map.svg)

- `name` is your project's short name, such as `book-lender`.
- `x.md` is the file with your idea, such as `docs/ideas/book-lender.md`.
- **If you remember only two things:** `/team-go name`, and "ask the advisor".

## What happens after /team-go?

![From idea to release: who works in each stage, what they write and what you decide](images/idea-to-release.svg)

A small job skips most of this: `/team-fix` uses only a builder and a reviewer, and
the tester and security when it is needed.

How much a task is checked depends on what a mistake would do to a real person: see
[the three levels](HOW-IT-WORKS.md#how-much-is-checked).

## The same as text

<details>
<summary>Open the lists, for searching or a screen reader</summary>

**Start or go on**

| You want to | Type |
|---|---|
| Prepare a project, once | `/team-setup` |
| Start a new idea | `/team-go docs/ideas/book-lender.md` |
| Go on, or start the next phase | `/team-go book-lender` |
| Fix a bug or make a small change | `/team-fix the date is wrong` |
| See where the project really is | `/team-status book-lender` |

**Run one step only.** `/team-go` does these for you.

| Step | Type | Who works |
|---|---|---|
| Is the idea good? | `/team-idea docs/ideas/book-lender.md` | researcher, product |
| Make the plan | `/team-plan book-lender` | product, designer, architect, reviewer, advisor |
| Build a phase | `/team-build book-lender phase 1` | builder, reviewer, tester, and security and designer if needed |
| Give it to users | `/team-release book-lender` | tester, security |
| Finish a phase | `/team-close book-lender` | lead |

**Just say it.** `Ask the advisor`, `Wait`, `What do I need to do?`, `What if ...`,
`Going to bed, carry on`, `Add this to FEEDBACK.md`. More in
[Talking to the lead](TALKING-TO-THE-LEAD.md).

**The specialists.** researcher, product, designer, architect, builder, reviewer,
tester, security, advisor. The lead calls them. Details in
[How it works](HOW-IT-WORKS.md#the-agents).

**Waits for your yes.** The brief, the plan, every merge, every release.

</details>

- Details of all of them: [every agent and every command](AGENTS-AND-SKILLS.md)
- What happens inside, step by step: [Inside the team](INSIDE.md)
