# How to install global Claude Code slash commands from this repo

Claude Code supports custom slash commands — prompt templates you invoke with `/command-name`
inside any Claude Code session. Commands stored in `~/.claude/commands/` are available globally
across every project on your machine.

This repo keeps those command files under version control and uses a single setup script to wire
them up on any device, so your commands stay in sync wherever you work.

---

## Prerequisites

| Tool | Minimum version | Notes |
|------|----------------|-------|
| [Claude Code](https://claude.ai/code) | any | CLI, desktop app, or VS Code extension |
| Git | any | to clone this repo |
| PowerShell 5.1+ | built into Windows 10/11 | Windows users only |

No additional tools are required. The setup script creates a **junction** (Windows) or
**symlink** (macOS / Linux) so Claude Code finds the commands at the path it expects
(`~/.claude/commands/`) while the real files live inside this repo and travel with `git pull`.

---

## One-time setup on a new device

### Windows (PowerShell)

```powershell
# 1. Clone the repo (choose any location you prefer)
git clone https://github.com/<your-username>/dotfiles.git $env:USERPROFILE\dotfiles

# 2. Run the setup script — it creates the junction automatically
& "$env:USERPROFILE\dotfiles\setup.ps1"
```

> **Note:** If you see a security prompt about running scripts, run
> `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` first, then retry step 2.

### macOS / Linux (bash)

The PowerShell setup script does not run on macOS or Linux. Create the symlink manually:

```bash
# 1. Clone the repo
git clone https://github.com/<your-username>/dotfiles.git ~/dotfiles

# 2. Back up the existing commands folder if one exists
[ -d ~/.claude/commands ] && mv ~/.claude/commands ~/.claude/commands.bak

# 3. Create the symlink
mkdir -p ~/.claude
ln -s ~/dotfiles/.claude/commands ~/.claude/commands
```

---

## Verify the setup

Open a new Claude Code session (CLI, desktop app, or VS Code extension) and type `/` — you
should see the commands from this repo listed alongside any built-in commands.

Alternatively, check that the link resolves correctly:

```powershell
# Windows
Get-Item "$env:USERPROFILE\.claude\commands" | Select-Object LinkType, Target
```

```bash
# macOS / Linux
ls -la ~/.claude/commands
```

---

## Keeping commands up to date

Once the junction or symlink is in place, keeping your commands current is just a `git pull`:

```powershell
# Windows
cd $env:USERPROFILE\dotfiles
git pull
```

```bash
# macOS / Linux
cd ~/dotfiles && git pull
```

No re-running of the setup script is needed — the junction/symlink already points at the
repo folder, so pulled changes are visible to Claude Code immediately.

---

## Adding your own commands

1. Create a `.md` file in `.claude/commands/` inside this repo.
2. The filename becomes the slash command name — `my-command.md` → `/my-command`.
3. Write a clear prompt in the file body. Claude Code passes the entire file as context
   when you invoke the command. See the existing files in that folder for examples.
4. Commit and push so the command is available on all your devices after a `git pull`.

```powershell
# Example
New-Item "C:\Users\<you>\dotfiles\.claude\commands\my-command.md"
# ... edit the file ...
cd C:\Users\<you>\dotfiles
git add .claude/commands/my-command.md
git commit -m "Add /my-command"
git push
```

---

## How it works

```
~/.claude/commands/          ← junction / symlink (created by setup)
        │
        └──► ~/dotfiles/.claude/commands/    ← real files, tracked by git
                    responsive-toolbar.md
                    <your-next-command>.md
```

Claude Code reads `~/.claude/commands/` at startup. Because that path is a junction/symlink
into the git repo, every `git pull` on the dotfiles repo instantly updates the commands Claude
Code sees — no copy steps, no manual syncing.

---

## Troubleshooting

| Symptom | Likely cause | Fix |
|---------|-------------|-----|
| Command not listed after setup | Claude Code not restarted | Close and reopen Claude Code |
| `setup.ps1` fails with access denied | Execution policy | `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` |
| Junction already exists warning | Setup run twice | Safe to ignore — script skips existing junctions |
| Edits to a command not reflected | Edited the wrong copy | Always edit inside `~/dotfiles/`, not `~/.claude/commands/` directly |
