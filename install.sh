#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
T3_USERDATA="${T3CODE_HOME:-$HOME/.t3}/userdata"
INCLUDE_DESKTOP=0
THEMES_ONLY=0

for arg in "$@"; do
  case "$arg" in
    --include-desktop) INCLUDE_DESKTOP=1 ;;
    --themes-only)     THEMES_ONLY=1 ;;
    -h|--help)
      echo "Usage: ./install.sh [--themes-only] [--include-desktop]"
      echo "  Installs T3 Code themes, keybindings, and portable client/server settings into $T3_USERDATA."
      echo "  --themes-only      Only install custom themes into userdata/themes/."
      echo "  --include-desktop  Also copy desktop-settings.json (window bounds & exposure mode)."
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 2
      ;;
  esac
done

mkdir -p "$T3_USERDATA/themes"

# 1. Install custom themes
for f in "$REPO_DIR"/themes/*; do
  [[ -f "$f" ]] || continue
  cp -f "$f" "$T3_USERDATA/themes/$(basename "$f")"
  echo "Theme: installed $T3_USERDATA/themes/$(basename "$f")"
done

if [[ "$THEMES_ONLY" -eq 1 ]]; then
  echo "Done (themes only)."
  exit 0
fi

backup_and_copy() {
  local src="$1"
  local dst="$2"
  [[ -f "$src" ]] || return 0
  if [[ -f "$dst" ]]; then
    cp -f "$dst" "${dst}.bak"
  fi
  cp -f "$src" "$dst"
  chmod 600 "$dst"
  echo "Installed $dst (backup saved to ${dst}.bak if existed)"
}

# 2. Keybindings & client settings
backup_and_copy "$REPO_DIR/keybindings.json" "$T3_USERDATA/keybindings.json"
backup_and_copy "$REPO_DIR/client-settings.json" "$T3_USERDATA/client-settings.json"

if [[ "$INCLUDE_DESKTOP" -eq 1 ]]; then
  backup_and_copy "$REPO_DIR/desktop-settings.json" "$T3_USERDATA/desktop-settings.json"
fi

# 3. Safely merge portable server settings without clobbering machine-specific fields
#    (preserves environmentName, mcpServers, providerInstances, projectSettingsOverrides)
if command -v node >/dev/null 2>&1 && [[ -f "$REPO_DIR/settings.json" ]]; then
  node -e '
    const fs = require("fs");
    const srcPath = process.argv[1];
    const dstPath = process.argv[2];
    const portable = JSON.parse(fs.readFileSync(srcPath, "utf8"));
    let existing = {};
    if (fs.existsSync(dstPath)) {
      fs.copyFileSync(dstPath, dstPath + ".bak");
      try { existing = JSON.parse(fs.readFileSync(dstPath, "utf8")); } catch {}
    }
    const keysToMerge = [
      "defaultTheme",
      "defaultThemeSetAt",
      "idleCompaction",
      "projectSettingsFolded",
      "githubStarPromptDismissed",
      "providerModelPreferences"
    ];
    for (const k of keysToMerge) {
      if (portable[k] !== undefined) existing[k] = portable[k];
    }
    fs.writeFileSync(dstPath, JSON.stringify(existing, null, 2) + "\n", { encoding: "utf8", mode: 0o600 });
    fs.chmodSync(dstPath, 0o600);
    console.log("Merged portable settings into " + dstPath);
  ' "$REPO_DIR/settings.json" "$T3_USERDATA/settings.json"
else
  echo "Skipped settings.json merge (node not found or settings.json missing)"
fi

echo "Done. Restart T3 Code (or reload theme/settings) if it is currently running."
