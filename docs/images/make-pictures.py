#!/usr/bin/env python3
"""Draws the pictures used in docs/MAP.md and docs/INSIDE.md.

After an agent or a command changes, edit the lists below and run:
    python3 docs/images/make-pictures.py
"""
from html import escape
from pathlib import Path

HERE = Path(__file__).parent
FONT = "-apple-system, 'Segoe UI', Helvetica, Arial, sans-serif"
MONO = "ui-monospace, Menlo, Consolas, 'Liberation Mono', monospace"
# name: (light fill, line, dark text)
COLOURS = {
    "purple": ("#EEEDFE", "#534AB7", "#3C3489"),
    "teal": ("#E1F5EE", "#0F6E56", "#085041"),
    "coral": ("#FAECE7", "#993C1D", "#712B13"),
    "blue": ("#E6F1FB", "#185FA5", "#0C447C"),
    "amber": ("#FAEEDA", "#854F0B", "#633806"),
    "gray": ("#F1F1F0", "#5E5E5E", "#2C2C2C"),
}

# Branch, colour, note, rows. A row is: (what you want, what you type or who, what happens)
MAP = [
    ("Start or go on", "purple", "Type this", [
        ("Prepare a project, once", "/team-setup", "Lead checks it and fills in CLAUDE.md"),
        ("Start a new idea", "/team-go docs/ideas/x.md", "Runs all steps, stops for your yes"),
        ("Go on, or next phase", "/team-go name", "Finds where it stopped and goes on"),
        ("Fix something small", "/team-fix what is wrong", "Builder and reviewer, no plan"),
        ("Where are we really?", "/team-status name", "Compares the notes with git"),
    ]),
    ("Run one step only", "teal", "/team-go does these for you", [
        ("Is the idea good?", "/team-idea x.md", "researcher, product"),
        ("Make the plan", "/team-plan name", "product, designer, architect, reviewer, advisor"),
        ("Build a phase", "/team-build name phase 1", "builder, reviewer, tester"),
        ("Give it to users", "/team-release name", "tester, security"),
        ("Finish a phase", "/team-close name", "Lead: lessons, clean up"),
    ]),
    ("Just say it", "blue", "Any time, in your own words", [
        ("You can't decide", "Ask the advisor", "A second opinion. It is not a yes"),
        ("You want it to stop", "Wait", "Stops and keeps the work"),
        ("What waits for you?", "What do I need to do?", "A short list, in order"),
        ("A new thought", "What if ...", "Gives a view and saves it"),
        ("You are leaving", "Going to bed, carry on", "Works on, never merges alone"),
        ("Not happy with it?", "Add this to FEEDBACK.md", "Helps to improve the kit"),
    ]),
    ("Who works for you", "coral", "The lead calls them, not you", [
        ("Is it worth building?", "researcher", "Competitors, prices, demand"),
        ("What is version 1?", "product", "Brief, and checks to pass"),
        ("How does it look?", "designer", "Screens and words"),
        ("How is it built?", "architect", "Phases and small tasks"),
        ("Write the code", "builder", "One task, one pull request"),
        ("Is the code right?", "reviewer", "New one every time"),
        ("Does it work?", "tester", "Runs it like a user"),
        ("Is it safe?", "security", "Login, money, personal data"),
        ("What would you pick?", "advisor", "Works for you, not the team"),
    ]),
    ("Waits for your yes", "amber", "Nobody goes past these", [
        ("1. Brief", "Worth building?", "Before any planning"),
        ("2. Plan", "The right phases?", "Before any code"),
        ("3. Merge", "Accept this piece?", "Every pull request, by name"),
        ("4. Release", "Give it to users?", "Every time"),
    ]),
]

STAGES = [
    ("Idea", ["researcher", "product"], "brief.md", "1. Is it worth building?"),
    ("Plan", ["product", "designer", "architect", "reviewer", "advisor"], "spec.md, design.md, plan.md", "2. Are the phases right?"),
    ("Build", ["builder", "reviewer", "tester", "security, if needed", "designer, at the end"], "code in a pull request", "3. Merge this piece?"),
    ("Close", ["lead"], "lessons, STATUS.md", "Try it. Start the next phase?"),
    ("Release", ["tester", "security"], "release.md", "4. Give it to users?"),
]


class Picture:
    def __init__(self, width, height, title, desc):
        self.w, self.h = width, height
        self.parts = [
            f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {width} {height}" width="{width}" height="{height}" role="img">',
            f"<title>{escape(title)}</title><desc>{escape(desc)}</desc>",
            '<defs><marker id="a" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse">'
            '<path d="M1 1 L9 5 L1 9" fill="none" stroke="#5E5E5E" stroke-width="1.6"/></marker></defs>',
            f'<rect width="{width}" height="{height}" rx="16" fill="#FFFFFF"/>',
        ]

    def box(self, x, y, w, h, colour, fill=True):
        light, line, _ = COLOURS[colour]
        self.parts.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="8" fill="{light if fill else "#FFFFFF"}" stroke="{line}"/>')

    def text(self, x, y, words, size=16, colour="#2C2C2C", bold=False, anchor="start", mono=False):
        self.parts.append(
            f'<text x="{x}" y="{y + size * 0.35:.1f}" font-family="{MONO if mono else FONT}" font-size="{size}" fill="{colour}" '
            f'font-weight="{600 if bold else 400}" text-anchor="{anchor}">{escape(words)}</text>')

    def path(self, d, colour="#5E5E5E", width=1.5, start=False, end=False):
        marks = (' marker-start="url(#a)"' if start else "") + (' marker-end="url(#a)"' if end else "")
        self.parts.append(f'<path d="{d}" fill="none" stroke="{colour}" stroke-width="{width}"{marks}/>')

    def save(self, name):
        (HERE / name).write_text("\n".join(self.parts + ["</svg>"]) + "\n", encoding="utf-8")


def team_map():
    row, gap, top = 38, 30, 120
    height = top + sum(len(b[3]) * row + gap for b in MAP) + 10
    p = Picture(1310, height, "Map of the agent team",
                "You talk to the lead. Five branches: commands to start or go on, single steps, things you can say, the nine specialists, and the four decisions that wait for you.")
    p.text(40, 46, "The agent team on one page", 28, bold=True)
    p.text(40, 80, "Find what you want, then type the words in the middle. name = your project, x.md = your idea file.", 17, "#5E5E5E")
    middle = top + (height - top) // 2 - 20
    p.box(40, middle - 62, 160, 124, "gray")
    p.text(120, middle - 34, "You", 20, bold=True, anchor="middle")
    p.text(120, middle - 6, "talk to the lead", 16, anchor="middle")
    p.text(120, middle + 22, "Start it with", 13, "#5E5E5E", anchor="middle")
    p.text(120, middle + 42, "claude --agent lead", 12, "#2C2C2C", anchor="middle", mono=True)
    y = top
    for name, colour, note, rows in MAP:
        light, line, dark = COLOURS[colour]
        tall = len(rows) * row
        centre = y + tall // 2
        p.path(f"M200 {middle} C 240 {middle}, 226 {centre}, 262 {centre}", line, 2.5)
        p.box(262, centre - 34, 210, 68, colour)
        p.text(367, centre - 11, name, 18, dark, True, "middle")
        p.text(367, centre + 14, note, 13, line, anchor="middle")
        for i, (want, words, result) in enumerate(rows):
            ry = y + i * row + row // 2
            p.path(f"M472 {centre} C 494 {centre}, 484 {ry}, 506 {ry}", line, 1.2)
            p.text(514, ry, want, 16)
            p.box(702, ry - 15, 226, 30, colour)
            command = words.startswith("/")
            p.text(815, ry, words, 13.5 if command else 15, dark, True, "middle", command)
            p.text(942, ry, result, 15, "#444444")
        y += tall + gap
    p.save("map.svg")


def journey():
    p = Picture(1240, 470, "From idea to release",
                "Five stages: idea, plan, build, close and release. Each shows who works, what is written, and what you decide at the end.")
    p.text(40, 46, "What /team-go does, from idea to release", 28, bold=True)
    p.text(40, 80, "The lead moves from left to right by itself, and stops at every orange box for you.", 17, "#5E5E5E")
    w, space = 208, 30
    for i, (name, agents, written, ask) in enumerate(STAGES):
        x = 40 + i * (w + space)
        p.box(x, 116, w, 250, "teal")
        p.text(x + w / 2, 142, name, 20, COLOURS["teal"][2], True, "middle")
        for k, agent in enumerate(agents):
            p.text(x + w / 2, 176 + k * 26, agent, 16, anchor="middle")
        p.text(x + w / 2, 322, "Writes", 13, COLOURS["teal"][1], anchor="middle")
        p.text(x + w / 2, 344, written, 13.5, anchor="middle")
        p.box(x, 378, w, 50, "amber")
        p.text(x + w / 2, 403, ask, 14.5, COLOURS["amber"][2], True, "middle")
        if i < len(STAGES) - 1:
            p.path(f"M{x + w + 5} 241 L{x + w + space - 5} 241", end=True)
    p.text(40, 450, "Build repeats for every task. Build and Close repeat for every phase. Release happens only when the plan says so or you ask.", 14, "#5E5E5E")
    p.save("idea-to-release.svg")


GROUPS = [
    ("Before any code", "coral", [("researcher", "Worth building?"), ("product", "What is version 1?"), ("designer", "Screens and words"), ("architect", "Phases and tasks")]),
    ("Writes the code", "teal", [("builder", "One task at a time")]),
    ("Checks the code", "blue", [("reviewer", "Reads the code"), ("tester", "Uses it like a person"), ("security", "Looks for misuse")]),
    ("Helps you decide", "amber", [("advisor", "Second opinion")]),
]


def messages():
    p = Picture(1080, 740, "How messages move in the agent team",
                "You talk with the lead. The lead sends a task to each of the nine specialists and gets a report back. Agents never talk to each other. All of them read the same project files.")

    def node(x, y, w, h, colour, name, note, size=18):
        _, line, dark = COLOURS[colour]
        p.box(x, y, w, h, colour)
        p.text(x + w / 2, y + h / 2 - 11, name, size, dark, True, "middle")
        p.text(x + w / 2, y + h / 2 + 13, note, 14, line, anchor="middle")

    node(410, 30, 260, 72, "gray", "You", "Decide and approve")
    p.path("M540 110 L540 146", start=True, end=True)
    node(380, 154, 320, 72, "purple", "Lead", "Writes tasks, reads reports")
    w = 235
    for i, (title, colour, agents) in enumerate(GROUPS):
        x = 40 + i * (w + 20)
        c = x + w / 2
        out = 435 + i * 70
        bend = 256 if i in (0, 3) else 276
        p.path(f"M{out} 234 L{out} {bend} L{c} {bend} L{c} 300", start=True, end=True)
        _, line, dark = COLOURS[colour]
        p.parts.append(f'<rect x="{x}" y="308" width="{w}" height="312" rx="10" fill="none" stroke="{line}" stroke-dasharray="5 4"/>')
        p.text(c, 331, title, 16, dark, True, "middle")
        for k, (name, note) in enumerate(agents):
            node(x + 14, 352 + k * 66, w - 28, 56, colour, name, note, 16)
    p.path("M540 660 L540 628", end=True)
    node(40, 668, 1000, 56, "gray", "Files in the project", "Rules, plan, status, code. Every agent reads them. Agents never talk to each other.", 17)
    p.save("messages.svg")


if __name__ == "__main__":
    team_map()
    journey()
    messages()
