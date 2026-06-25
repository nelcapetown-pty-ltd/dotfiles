<!-- Replace the ASCII mark below with your SVG brand mark:
     <p align="center"><img src="docs/assets/nel-knot.svg" width="96" alt="Nel Cape Town recursive knot"/></p>
-->

<pre align="center">
  ╭──────╮  ╭──────╮
  │ ╭────╯  ╰────╮ │
  │ │              │ │
  │ ╰────╮  ╭────╯ │
  ╰────╮ ╰──╯ ╭────╯
  ╭────╯ ╭──╮ ╰────╮
  │ ╭────╯  ╰────╮ │
  │ │              │ │
  │ ╰────╮  ╭────╯ │
  ╰──────╯  ╰──────╯
</pre>

<h1 align="center">nel cape town · dotfiles</h1>
<p align="center"><em>Deliberate tools, precisely placed.</em></p>

---

## What this is

This repository is the single source of truth for developer tooling configuration
that should follow you everywhere — across devices, across projects, across time.

Right now it focuses on **Claude Code global slash commands**: reusable AI prompt
templates that encode hard-won patterns and best practices so they never have to be
rediscovered twice. As the collection grows, this repo may expand to cover shell
aliases, editor settings, and other configuration worth carrying.

Everything here is intentional. Nothing is committed by accident.

---

## Contents

```
dotfiles/
├── .claude/
│   └── commands/             # Global Claude Code slash commands
│       └── responsive-toolbar.md   # /responsive-toolbar — audit nav bar layouts
├── docs/
│   └── how-to/
│       └── claude-code-global-commands.md  # Full setup guide
├── setup.ps1                 # One-shot Windows setup script
├── .gitignore
├── LICENSE.txt
└── README.md
```

---

## Quick start

**Windows** — clone and run the setup script once per device:

```powershell
git clone https://github.com/nelcapetown/dotfiles.git $env:USERPROFILE\dotfiles
& "$env:USERPROFILE\dotfiles\setup.ps1"
```

**macOS / Linux** — clone and create the symlink manually:

```bash
git clone https://github.com/nelcapetown/dotfiles.git ~/dotfiles
mkdir -p ~/.claude
ln -s ~/dotfiles/.claude/commands ~/.claude/commands
```

Restart Claude Code. Type `/` — your commands will be there.

For a complete walkthrough including verification steps, troubleshooting, and
instructions for adding your own commands, see
[docs/how-to/claude-code-global-commands.md](docs/how-to/claude-code-global-commands.md).

---

## Keeping up to date

Once the junction or symlink is in place, a pull is all you need on any device:

```bash
cd ~/dotfiles && git pull   # macOS / Linux
cd $env:USERPROFILE\dotfiles; git pull   # Windows
```

No re-running the setup script. Changes are live immediately.

---

## The philosophy

Good configuration is invisible. You shouldn't have to think about setting up
a new machine, remember to recreate a shortcut, or re-explain a pattern to your
tools. This repository exists to make the right defaults automatic — so attention
can stay on the work itself.

---

## License

Released under the [MIT License](LICENSE.txt).  
© 2026 [Nel Cape Town (Pty) Ltd](https://nelcapetown.com) · Cape Town, South Africa
