#!/usr/bin/env bash
set -euo pipefail

# Idempotent macOS installer — a Lumon Industries production
# Usage (stable): /bin/bash -c "$(curl -fsSL https://github.com/bobbravo2/innie/releases/latest/download/install.sh)"
# Usage (main): /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/bobbravo2/innie/main/install.sh)"

echo "🏢 Welcome to Lumon Industries."
echo "   Your innie has been activated. Initiating Macrodata Refinement environment..."
echo ""

# 1. Homebrew — the package handler of the Severed Floor
if ! command -v brew &>/dev/null; then
  echo "🍺 Homebrew not found. Refining package manager from the source..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  echo "🍺 Homebrew already refined. Updating the bins..."
  brew update
fi

# 2. GCP CLI — access to the outer cloud (outie's cloud, really)
if ! command -v gcloud &>/dev/null; then
  echo "☁️  Google Cloud CLI has been placed in the perpetual testing bin. Refining..."
  brew install --cask google-cloud-sdk
else
  echo "☁️  Google Cloud CLI already present on the Severed Floor."
fi

# 3. Cursor — the IDE your innie deserves
CURSOR_APP_PATH="${CURSOR_APP_PATH:-/Applications/Cursor.app}"
if brew list --cask cursor &>/dev/null; then
  echo "🖥️  Cursor is already on the Severed Floor."
elif [[ -d "$CURSOR_APP_PATH" ]]; then
  echo "🖥️  Cursor app already detected at $CURSOR_APP_PATH. Skipping cask install to avoid conflicts."
else
  echo "🖥️  Cursor awaits in the Break Room. Installing..."
  brew install --cask cursor
fi

# 4. Claude — your Optics & Design colleague
if ! brew list --cask claude &>/dev/null; then
  echo "🤖 Claude has not yet reported to their department. Installing..."
  brew install --cask claude
else
  echo "🤖 Claude is already seated at their workstation."
fi

# 5. OpenShift CLI (oc) — the container corridor
if ! command -v oc &>/dev/null; then
  echo "🔴 OpenShift CLI has been approved by Ms. Cobel. Installing..."
  brew install openshift-cli
else
  echo "🔴 OpenShift CLI is already badged in."
fi

# 6. GitHub CLI — your outie's code vault
if ! command -v gh &>/dev/null; then
  echo "🐙 GitHub CLI not found. Submitting a waiver to O&D... Installing..."
  brew install gh
else
  echo "🐙 GitHub CLI is already on the floor."
fi

# 7. uvx (via uv) — lightning-fast Python tooling
if ! command -v uvx &>/dev/null; then
  echo "⚡ uvx not detected. The handbook requires it. Installing via uv..."
  brew install uv
else
  echo "⚡ uvx is already present and accounted for."
fi

# 8. Python 3.10+ and pip — the serpent of productivity
has_supported_python() {
  command -v python3 &>/dev/null &&
    python3 -c 'import sys; sys.exit(sys.version_info < (3, 10))'
}

if ! has_supported_python; then
  echo "🐍 Python 3.10+ required on the floor. Installing..."
  brew install python
  # Bash may still have the old interpreter's location cached.
  hash -r
  if ! has_supported_python; then
    echo "Python 3.10+ is still unavailable. Check your PATH or active virtual environment and rerun the installer." >&2
    exit 1
  fi
else
  echo "🐍 Python is already slithering through the floor."
fi

# 9. Miro — the visual collaboration board
if ! brew list --cask miro &>/dev/null; then
  echo "🪄 Miro has not been cleared by the O&D department. Installing..."
  brew install --cask miro
else
  echo "🪄 Miro is already on the Severed Floor."
fi

# 10. Podman Desktop — local containers without the outer daemon
if ! brew list --cask podman-desktop &>/dev/null; then
  echo "🐳 Podman Desktop has not been issued a corridor badge. Installing..."
  brew install --cask podman-desktop
else
  echo "🐳 Podman Desktop is already cleared for the floor."
fi

# 11. Google Workspace CLI (gws) — one API for all of Workspace
if ! command -v gws &>/dev/null; then
  echo "📧 Google Workspace CLI has not reported for duty. Installing..."
  brew install googleworkspace-cli
else
  echo "📧 Google Workspace CLI is already filing reports on the floor."
fi

# 11. Node.js + npm — the outie's stack, reluctantly acknowledged on the floor
if ! command -v node &>/dev/null; then
  echo "📦 Node.js not found. The outie's toolchain stops at the elevator; this innie's shift needs the runtime. Installing..."
  brew install node
else
  echo "📦 Node.js is already on the Severed Floor. npm says it isn't Defiant Jazz in node_modules—just dependencies."
fi

# 12. cloc — count lines of code across the Severed Floor
if ! command -v cloc &>/dev/null; then
  echo "🔢 cloc not found. The numbers must be counted. Installing..."
  brew install cloc
else
  echo "🔢 cloc is already tallying lines on the Severed Floor."
fi

# 13. act — run GitHub Actions locally without leaving the Severed Floor
if ! command -v act &>/dev/null; then
  echo "🎬 act not found. The Board requires local CI. Installing..."
  brew install act
else
  echo "🎬 act is already running scenes on the Severed Floor."
fi

# 14. Ollama — local models for the Severed Floor
if ! command -v ollama &>/dev/null; then
  echo "🦙 Ollama not found. The work needs a local model stack. Installing..."
  brew install ollama
else
  echo "🦙 Ollama is already running on the Severed Floor."
fi


# 15. codex-cli — OpenAI Codex CLI agent
if ! command -v codex &>/dev/null; then
  echo "🤖 codex-cli not found. The Board has authorised autonomous coding on the floor. Installing..."
  npm install -g @openai/codex
else
  echo "🤖 codex-cli is already refining code on the Severed Floor."
fi

# 16. Codexbar — menu bar companion for Codex
if ! brew list --cask codexbar &>/dev/null; then
  echo "📊 Codexbar has not been stationed at the menu bar. Installing..."
  brew install --cask steipete/tap/codexbar
else
  echo "📊 Codexbar is already keeping watch from the menu bar."
fi

# 17. Tilt — local dev environment orchestrator
if ! command -v tilt &>/dev/null; then
  echo "🔦 Tilt not found. The dev environment needs orchestrating. Installing..."
  brew install tilt
else
  echo "🔦 Tilt is already illuminating the Severed Floor."
fi

# 18. Podman CLI — local containers
if ! command -v podman &>/dev/null; then
  echo "📦 Podman CLI not found. Installing..."
  brew install podman
else
  echo "📦 Podman CLI is already on the Severed Floor."
fi

# 19. Git — keep a record of the refinements
if ! command -v git &>/dev/null; then
  echo "🗂️  Git not found. Installing..."
  brew install git
else
  echo "🗂️  Git is already tracking refinements."
fi

echo ""
echo "✅ Macrodata Refinement environment initialised."
echo "   The work is mysterious and important. Praise Kier. 🫱"
