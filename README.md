# T3 Code Config

Personal **T3 Code** configuration backup (custom theme, UI preferences, keybindings, and portable server settings — sanitized with no secrets, tokens, databases, or machine-specific paths).

## What's Included

- **`themes/cloudbreaker-evening.json`** + **`themes/cloudbreaker-evening.png`** — Custom **Cloudbreaker Evening** dark theme (`defaultTheme: "cloudbreaker-evening"`).
- **`client-settings.json`** — T3 Code UI preferences (font sizes, chat/diff layout, notifications, sidebar settings, speech/snapshot settings, telemetry tier; local audio device IDs stripped).
- **`keybindings.json`** — Custom T3 Code keyboard shortcuts.
- **`settings.json`** — Portable server settings (`defaultTheme`, `idleCompaction`, `providerModelPreferences`, and enabled `providerInstances`). OS-specific binary paths, project UUID overrides, and `mcpServers` are intentionally omitted so per-machine setups aren't clobbered.
- **`desktop-settings.json`** — Desktop app window bounds & `serverExposureMode` (opt-in during install via `--include-desktop` / `-IncludeDesktop`).

> **Never committed:** `secrets/`, `statev2.sqlite*`, `connection-catalog.json`, `providers/`, `logs/`, API keys, or OAuth tokens.

## Install on Another Machine

### macOS / Linux

```bash
gh repo clone CutzuDev/t3-code-config ~/.local/share/t3-code-config
cd ~/.local/share/t3-code-config
./install.sh
# Optional flags:
#   ./install.sh --themes-only
#   ./install.sh --include-desktop
```

### Windows (PowerShell)

```powershell
gh repo clone CutzuDev/t3-code-config "$HOME\.local\share\t3-code-config"
& "$HOME\.local\share\t3-code-config\install.ps1"
# Optional flags:
#   & "$HOME\.local\share\t3-code-config\install.ps1" -ThemesOnly
#   & "$HOME\.local\share\t3-code-config\install.ps1" -IncludeDesktop
```

The installers back up any overwritten files (`*.bak`) and **merge** only portable keys into `~/.t3/userdata/settings.json` so each environment keeps its own `environmentName`, `mcpServers`, and local binary paths intact.
