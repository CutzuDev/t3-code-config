# T3 Code Config

Personal **T3 Code** configuration backup and full-stack bootstrap guide (custom theme, UI preferences, keybindings, portable server settings, Pi 9-model Vercel Token Pass catalog, and AI-mode setup prompts — sanitized with **no secrets, tokens, databases, or machine-specific paths**).

> **Full AI-Mode Setup Guide (T3 Code + Pi + Vercel Token Pass + All Skills + Linux Browser Stack):**
> Read **[`SETUP_GUIDE.md`](./SETUP_GUIDE.md)** for copy-paste AI bootstrap prompts (Windows, macOS, and Linux/Raspberry Pi) and manual step-by-step instructions.

## What's Included

- **[`SETUP_GUIDE.md`](./SETUP_GUIDE.md)** — Complete AI-mode & manual setup guide covering T3 Code, Pi + Vercel Token Pass (9-model allowlist), all skills from [`CutzuDev/agent-skills`](https://github.com/CutzuDev/agent-skills) (`vercel-token-pass`, `browser-use`, `awake`, `fan`), Playwright MCP for T3 Code & Pi, and secret hygiene.
- **`themes/cloudbreaker-evening.json`** + **`themes/cloudbreaker-evening.png`** — Custom **Cloudbreaker Evening** dark theme (`defaultTheme: "cloudbreaker-evening"`).
- **`pi/models.json`** — Portable 9-model `vercel-token-pass` provider allowlist for Pi (no API keys; excludes Opus/GPT/Gemini and `-fast` variants).
- **`client-settings.json`** — T3 Code UI preferences (font sizes, chat/diff layout, notifications, sidebar settings, speech/snapshot settings, telemetry tier; local audio device IDs stripped).
- **`keybindings.json`** — Custom T3 Code keyboard shortcuts.
- **`settings.json`** — Portable server settings (`defaultTheme`, `idleCompaction`, `providerModelPreferences`, and enabled `providerInstances`). OS-specific binary paths, project UUID overrides, and `mcpServers` are intentionally omitted so per-machine setups aren't clobbered.
- **`desktop-settings.json`** — Desktop app window bounds & `serverExposureMode` (opt-in during install via `--include-desktop` / `-IncludeDesktop`).

> **Never committed:** `secrets/`, `auth.json`, `~/.vnc/passwd`, `statev2.sqlite*`, `connection-catalog.json`, `providers/`, `logs/`, API keys, or OAuth tokens.

## Quick Install

### macOS / Linux

```bash
git clone https://github.com/CutzuDev/t3-code-config.git ~/.local/share/t3-code-config
cd ~/.local/share/t3-code-config
./install.sh
# Optional flags:
#   ./install.sh --themes-only
#   ./install.sh --include-desktop
```

### Windows (PowerShell)

```powershell
git clone https://github.com/CutzuDev/t3-code-config.git "$HOME\.local\share\t3-code-config"
& "$HOME\.local\share\t3-code-config\install.ps1"
# Optional flags:
#   & "$HOME\.local\share\t3-code-config\install.ps1" -ThemesOnly
#   & "$HOME\.local\share\t3-code-config\install.ps1" -IncludeDesktop
```

The installers back up any overwritten files (`*.bak`) and **merge** only portable keys into `~/.t3/userdata/settings.json` so each environment keeps its own `environmentName`, `mcpServers`, and local binary paths intact.
