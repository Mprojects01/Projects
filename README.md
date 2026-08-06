# Laptop Setup

Scripts and notes for getting this laptop set up for development, starting with Claude Code.

## Install Claude Code

### macOS / Linux / WSL

Clone this repo and run the setup script:

```sh
git clone https://github.com/mprojects01/projects.git
cd projects
bash setup-claude.sh
```

Or skip the clone and run the official installer directly:

```sh
curl -fsSL https://claude.ai/install.sh | bash
```

### Windows (native, no WSL)

Open PowerShell and run:

```powershell
irm https://claude.ai/install.ps1 | iex
```

## After installing

1. Open a **new** terminal window.
2. `cd` into any project folder.
3. Run `claude`.
4. Sign in with your Claude account (browser window opens automatically).

From then on, just run `claude` inside any folder to start a session there.

## Useful commands

| Command | What it does |
| --- | --- |
| `claude` | Start an interactive session in the current folder |
| `claude "fix the failing tests"` | Start with an initial prompt |
| `claude update` | Update to the latest version |
| `claude doctor` | Diagnose installation problems |
| `/help` (inside a session) | List in-session commands |
