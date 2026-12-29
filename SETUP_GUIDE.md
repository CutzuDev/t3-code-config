# Complete AI-Mode Setup Guide (T3 Code + Pi + Vercel Token Pass + Skills + Browser Stack)

This guide bootstraps a brand-new machine (**Windows**, **macOS**, or **Linux x86_64 / Raspberry Pi ARM64**) with your full T3 Code environment, **Pi + Vercel Token Pass (9-model allowlist)**, all global skills (**`vercel-token-pass`**, **`browser-use`**, plus **`awake`** & **`fan`** on macOS), and (on Linux) the persistent headed browser + Playwright MCP stack—with **zero secrets stored in git or pasted in chat**.

---

## 1. AI Mode (Copy-Paste Bootstrap Prompts)

Paste the matching prompt below into **T3 Code**, **Claude Code**, **Codex**, **Antigravity**, or **Pi** on the target machine.

### Option A: New Desktop Machine (Windows or macOS)

```text
Set up my full T3 Code + Pi + Vercel Token Pass + global skills environment on this machine using my repos (never ask me to paste API keys in plain chat — use `request_secret` with `delivery: "file"` or interactive login, and never print any secret):

1. T3 Code Config & Theme:
   - Clone (or `git pull --ff-only`) `https://github.com/CutzuDev/t3-code-config` into `~/.local/share/t3-code-config` (using `git clone https://github.com/CutzuDev/t3-code-config.git ~/.local/share/t3-code-config` or `gh repo clone CutzuDev/t3-code-config ~/.local/share/t3-code-config`).
   - Run the OS installer:
     - macOS: `~/.local/share/t3-code-config/install.sh`
     - Windows (PowerShell): `& "$HOME\.local\share\t3-code-config\install.ps1"`
   - This installs the `Cloudbreaker Evening` theme, keybindings, client UI preferences, and safely merges portable settings into `~/.t3/userdata/settings.json` without overwriting machine-specific MCPs or paths.

2. Pi + Vercel Token Pass (9-Model Allowlist — no Opus/GPT/Gemini/`-fast`):
   - Ensure `pi` (`@earendil-works/pi-coding-agent`) is installed.
   - Merge `~/.local/share/t3-code-config/pi/models.json` (`providers["vercel-token-pass"]` with the 9 Token Pass featured models) into `~/.pi/agent/models.json`.
   - Check `~/.pi/agent/auth.json` (never print keys). If `"vercel-token-pass"` is missing (and `"vercel-ai-gateway"` isn't there to rename), ask me for my Token Pass-scoped API key via `request_secret` (`delivery: "file"`) and write `{"vercel-token-pass": {"type": "api_key", "key": "<from file>"}}` into `~/.pi/agent/auth.json` (preserving any existing providers like `deepseek`, with `0600` permissions on macOS/Linux).
   - Remove `"vercel-ai-gateway"` from `auth.json` if present so the 300+ non-Token-Pass gateway models stay hidden.
   - Verify with `pi --list-models` that only `vercel-token-pass/*` (9 models) + any existing direct providers (e.g. `deepseek`) appear.

3. Global Skills (`vercel-token-pass` + `browser-use`, plus `awake` & `fan` on macOS):
   - Clone (or `git pull --ff-only`) `https://github.com/CutzuDev/agent-skills` into `~/.local/share/agent-skills`.
   - Run `~/.local/share/agent-skills/install.sh` (macOS) or `& "$HOME\.local\share\agent-skills\install.ps1"` (Windows).
   - Confirm links exist for all detected harnesses: Antigravity (`~/.gemini/config/skills/` + `~/.t3/userdata/providers/antigravity/*/config/skills.json`), Claude Code (`~/.claude/skills/`), Codex (`~/.codex/skills/`), and Pi / Shared Agents (`~/.agents/skills/`).

4. Desktop Playwright MCP (`playwright-edge` via Browser Extension):
   - Check if `playwright-edge` is already registered in T3 Code (`t3_mcp_servers_read`) and in Pi (`~/.pi/agent/mcp.json`).
   - If missing, ask me for my **Playwright MCP Bridge extension token** via `request_secret` (`secretRef` for T3 Code, or `delivery: "file"` for Pi — never in plain chat). **Important:** the Edge extension's copy button copies `PLAYWRIGHT_MCP_EXTENSION_TOKEN=<token>` — always strip any leading `PLAYWRIGHT_MCP_EXTENSION_TOKEN=` prefix so ONLY the bare token value is stored (otherwise Edge rejects it as an invalid token and times out after 30s).
   - Register `playwright-edge`:
     - **macOS:** `command: "npx"`, `args: ["-y", "@playwright/mcp@latest", "--extension", "--browser=msedge", "--background", "--close-tabs-on-disconnect"]`
     - **Windows:** `command: "cmd"`, `args: ["/c", "npx", "-y", "@playwright/mcp@latest", "--extension", "--browser=msedge", "--background", "--close-tabs-on-disconnect"]`
     - **Env:** `PLAYWRIGHT_MCP_EXTENSION_TOKEN` (bare token value only)
     - Configure it in **both** T3 Code (via `t3_mcp_server_update`) **and** Pi (`~/.pi/agent/mcp.json`, `"exposure": "deferred"`).

5. Verify (read-only, no secrets printed):
   - Run `node ~/.agents/skills/vercel-token-pass/scripts/token_pass_usage.mjs status` and display the `[█···]` usage bars.
   - Run `pi mcp list` to verify `playwright-edge` connects cleanly (requires Edge + Playwright MCP Bridge extension open).
   - On macOS, also run `python3 ~/.agents/skills/awake/scripts/caffeinate_ctl.py status` and `python3 ~/.agents/skills/fan/scripts/fan_ctl.py status`.
   - Report status per component and remind me if any T3 Code provider toggles (`Pi`, `Antigravity`) need enabling in T3 Settings.
```

---

### Option B: New Linux Headless / Browser Server (x86_64 or Raspberry Pi ARM64)

```text
Set up my full Linux T3 Code + Pi + Vercel Token Pass + skills (`vercel-token-pass` & `browser-use`) + persistent headed browser stack on this host (never ask for API keys or VNC passwords in plain chat — use `request_secret` with `delivery: "file"`, and never print secrets):

1. T3 Code Config & Theme:
   - Clone (or `git pull --ff-only`) `CutzuDev/t3-code-config` into `~/.local/share/t3-code-config`.
   - Run `~/.local/share/t3-code-config/install.sh`.

2. Pi + Vercel Token Pass (9-Model Allowlist):
   - Merge `~/.local/share/t3-code-config/pi/models.json` (`providers["vercel-token-pass"]`) into `~/.pi/agent/models.json`.
   - If `"vercel-token-pass"` is missing from `~/.pi/agent/auth.json`, prompt via `request_secret` (`delivery: "file"`) for my Token Pass-scoped API key and save it under `"vercel-token-pass"` (`chmod 600 ~/.pi/agent/auth.json`, preserving existing providers and removing `"vercel-ai-gateway"` so non-Token-Pass models don't appear).
   - Verify with `pi --list-models`.

3. Global Skills (`vercel-token-pass` + `browser-use`):
   - Clone (or `git pull --ff-only`) `https://github.com/CutzuDev/agent-skills` into `~/.local/share/agent-skills`.
   - Run `~/.local/share/agent-skills/install.sh` (automatically skips macOS-only `awake`/`fan`, links `vercel-token-pass` and `browser-use` into Antigravity + T3 Antigravity `config/skills.json`, Claude Code, Codex, and `~/.agents/skills` for Pi).

4. Persistent Headed Browser + noVNC + Playwright MCP Stack (if not already running):
   - Install prerequisites: `tigervnc-standalone-server`, `openbox`, `tint2`, `websockify`, `novnc`, `wmctrl`, `ffmpeg`, `jq`, `curl`, `yt-dlp`, `@playwright/mcp` (global npm), and either Microsoft Edge (x86_64) or Chromium (ARM64/x86_64).
   - Set `~/.vnc/passwd` (`chmod 600`) via `request_secret` (`delivery: "file"`) piped to `vncpasswd -f > ~/.vnc/passwd` (never print or echo the password).
   - Copy `~/.local/share/agent-skills/browser-use/scripts/playwright-win11-init.cjs` to `~/.local/share/playwright-win11-init.cjs` and create `~/.local/share/playwright-mcp-output`.
   - Configure `systemd --user` services (`vnc-display` on `:99` loopback `:5999`, `openbox-display`, `tint2-panel`, `novnc` on `0.0.0.0:6080`, and `edge-browser` or `chromium-browser` with `--remote-debugging-port=9222 --remote-debugging-address=127.0.0.1` + persistent profile dir + `Restart=always`). Enable lingering (`loginctl enable-linger "$USER"`).
   - Register the Playwright MCP server (`playwright-edge` on Edge hosts or `playwright-browser` on Chromium hosts) in **BOTH**:
     a) **T3 Code global MCP** via `t3_mcp_server_update` (never hand-edit T3's `settings.json` for MCPs), AND
     b) **Pi's `~/.pi/agent/mcp.json`** (`0600`) with `"exposure": "deferred"` so Pi's `tool_search` natively discovers all 25 `browser_*` tools.

5. Verify Everything (no secrets printed):
   - `node ~/.agents/skills/vercel-token-pass/scripts/token_pass_usage.mjs status` (display `[█···]` bars)
   - `bash ~/.agents/skills/browser-use/scripts/browser-health.sh status`
   - `pi mcp list` (confirm `connected, 25 tools (deferred, global)`)
   - Report the host's live noVNC URL (`http://<lan-ip>:6080/`) and confirm all 4 harnesses (`Claude`, `Codex`, `Antigravity`, `Pi`) see both skills and the browser MCP.
```

---

## 2. Manual Setup Reference

### A. T3 Code Config & Theme (`CutzuDev/t3-code-config`)

- **macOS / Linux:**
  ```bash
  git clone https://github.com/CutzuDev/t3-code-config.git ~/.local/share/t3-code-config
  ~/.local/share/t3-code-config/install.sh
  ```
- **Windows (PowerShell):**
  ```powershell
  git clone https://github.com/CutzuDev/t3-code-config.git "$HOME\.local\share\t3-code-config"
  & "$HOME\.local\share\t3-code-config\install.ps1"
  ```

### B. Pi + Vercel Token Pass (9-Model Allowlist)

1. **Create a Token Pass-scoped API key** in Vercel Dashboard → Team → **AI Gateway → API Keys** (restricted to **Token Pass only** so requests never fall back to pay-as-you-go Gateway credits).
2. **Install the 9-model allowlist** into `~/.pi/agent/models.json` from [`pi/models.json`](./pi/models.json).
   - **Why a custom `vercel-token-pass` provider instead of built-in `vercel-ai-gateway`?**
     Putting a key under Pi's built-in `vercel-ai-gateway` exposes all 313+ gateway models (Claude Opus, GPT, Gemini, and `-fast` variants that return HTTP `403` on Token Pass-scoped keys). Defining `vercel-token-pass` in `models.json` exposes **only** the 9 working Token Pass featured models:
     - `zai/glm-5.4`, `zai/glm-5.3`, `zai/glm-5.3-flash`
     - `moonshotai/kimi-k3`, `moonshotai/kimi-k3.1-pro`
     - `deepseek/deepseek-v4.1-flash`, `deepseek/deepseek-v4.1-flash-1017`, `deepseek/deepseek-v4.1-flash-1214`
     - `amazon/ergo-1.0`
3. **Save the key privately in `~/.pi/agent/auth.json`** (`chmod 600` on macOS/Linux):
   ```json
   {
     "vercel-token-pass": {
       "type": "api_key",
       "key": "<YOUR_TOKEN_PASS_SCOPED_KEY>"
     }
   }
   ```
   *(Keep any other providers like `"deepseek"` alongside it; do **not** keep `"vercel-ai-gateway"` in `auth.json` if you want non-Token-Pass models hidden.)*
4. **Verify:**
   ```bash
   pi --list-models
   ```

### C. Global Skills (`CutzuDev/agent-skills`)

All skills live in https://github.com/CutzuDev/agent-skills:

| Skill | Platforms | Purpose |
| :--- | :--- | :--- |
| `vercel-token-pass` | macOS, Linux, Windows | Live Token Pass monthly pool & 5-hour window meter with `[█···]` bars |
| `browser-use` | macOS, Linux, Windows | Persistent Edge/Chromium via Playwright MCP (extension on desktop; CDP + noVNC + 1080p recording on Linux) |
| `awake` | macOS | Detached `caffeinate` + display brightness control |
| `fan` | macOS | AppleSMC fan RPM/percentage/auto control |

Install across all detected harnesses (**Antigravity** + T3 `config/skills.json`, **Claude Code**, **Codex**, and **Pi** via `~/.agents/skills/`):

```bash
# macOS / Linux
git clone https://github.com/CutzuDev/agent-skills.git ~/.local/share/agent-skills
~/.local/share/agent-skills/install.sh
```

```powershell
# Windows (PowerShell)
git clone https://github.com/CutzuDev/agent-skills.git "$HOME\.local\share\agent-skills"
& "$HOME\.local\share\agent-skills\install.ps1"
```

### D. Playwright MCP Wiring for T3 Code & Pi (Desktop + Linux)

T3 Code injects its global `mcpServers` into Claude, Codex, and Antigravity, **but Pi reads its own user-level `~/.pi/agent/mcp.json`**. Configure the Playwright MCP server in **both** T3 Code (via `t3_mcp_server_update`) and `~/.pi/agent/mcp.json` (`chmod 600` on macOS/Linux) with `"exposure": "deferred"`:

**Windows & macOS Desktop (Playwright MCP Bridge extension in Edge):**
```json
{
  "mcpServers": {
    "playwright-edge": {
      "command": "npx",
      "args": [
        "-y",
        "@playwright/mcp@latest",
        "--extension",
        "--browser=msedge",
        "--background",
        "--close-tabs-on-disconnect"
      ],
      "env": {
        "PLAYWRIGHT_MCP_EXTENSION_TOKEN": "${PLAYWRIGHT_MCP_EXTENSION_TOKEN}"
      },
      "exposure": "deferred",
      "description": "Control desktop Microsoft Edge via the Playwright MCP Bridge extension."
    }
  }
}
```
*(On Windows, use `"command": "cmd"` and prepend `"/c"` to `"args"` before `"npx"`. When copying the token from the Edge Playwright MCP Bridge extension, strip any leading `PLAYWRIGHT_MCP_EXTENSION_TOKEN=` prefix—store ONLY the bare token value after `=`, or Edge will reject it as an invalid token and time out after 30s.)*

**Linux Headless Browser Hosts (CDP `127.0.0.1:9222` + `:99`):**

```json
{
  "mcpServers": {
    "playwright-browser": {
      "command": "/home/<user>/.npm-global/bin/playwright-mcp",
      "args": [
        "--cdp-endpoint=http://127.0.0.1:9222",
        "--close-tabs-on-disconnect",
        "--output-dir=/home/<user>/.local/share/playwright-mcp-output",
        "--file-paths=absolute",
        "--user-agent=Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0",
        "--init-page=/home/<user>/.local/share/playwright-win11-init.cjs"
      ],
      "env": { "DISPLAY": ":99" },
      "exposure": "deferred",
      "description": "Control this host's persistent non-headless browser over CDP (127.0.0.1:9222, 1920x1080, noVNC :6080) via browser_* tools."
    }
  }
}
```

*(Use `"playwright-edge"` as the server name on Edge hosts.)* Verify with:

```bash
pi mcp list
# Expected: playwright-browser: connected, 25 tools (deferred, global)
```

### E. VNC Password Reset (Linux Browser Hosts)

```bash
ssh -t <host> 'vncpasswd ~/.vnc/passwd'
```

*(Answer `n` to the view-only password prompt; TigerVNC passwords are max 8 characters and take effect on the next noVNC login without restarting the browser.)*

---

## 3. Secret & Privacy Hygiene Rules

- **Never commit or paste in chat:**
  - `~/.pi/agent/auth.json` (API keys / OAuth tokens)
  - `~/.vnc/passwd` (VNC password file)
  - `~/.t3/userdata/secrets/`, `statev2.sqlite*`, `connection-catalog.json`, `usage-*.json`, `logs/`
  - Private LAN IPs, VPN names, or browser profile cookies (`~/.local/share/*-t3-profile/`)
- **Always use `request_secret` (`delivery: "file"`)** in T3 Code when an AI agent needs an API key, sudo password, or VNC password, and read it directly inside a script without echoing it.
- **Check Token Pass usage anytime:** run `$vercel-token-pass` (or `node ~/.agents/skills/vercel-token-pass/scripts/token_pass_usage.mjs status`).
