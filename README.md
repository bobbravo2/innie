# innie 🏢

[![CI](https://github.com/bobbravo2/innie/actions/workflows/ci.yml/badge.svg)](https://github.com/bobbravo2/innie/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Contributions welcome](https://img.shields.io/badge/contributions-welcome-brightgreen.svg?style=flat)](CONTRIBUTING.md)

> *"We hope you will be very happy here."* — Lumon Industries

**innie** is an idempotent macOS installer — named after the severed work-self from the Apple TV+ series [Severance](https://tv.apple.com/us/show/severance/umc.cmc.1srk2goyh2q2zdxcx605w8vtx). Think of it as the **Macrodata Refinement department onboarding packet**: your outie has generously volunteered you for this floor. This handbook provisions your workstation. You will not remember why.

Just as an innie arrives at Lumon with no memory of the outside world, this installer provisions a fresh work environment from scratch, every time, safely.

Run it once. Run it again. Your innie won't remember the previous session, but the tools will still be there.

## Local installer

`install.sh` is the product. Releases package the same installer for the path of least resistance, and CI stays focused on quality gates.

Stable (latest release):

```bash
/bin/bash -c "$(curl -fsSL https://github.com/bobbravo2/innie/releases/latest/download/install.sh)"
```

Bleeding edge (main branch):

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/bobbravo2/innie/main/install.sh)"
```

## What the installer provisions

The following tools are installed (or skipped if already present):

| Tool | Install method |
|---|---|
| [Homebrew](https://brew.sh) | Official install script |
| [Google Cloud CLI](https://cloud.google.com/sdk/docs/install) | `brew install --cask google-cloud-sdk` |
| [Cursor](https://cursor.sh) | `brew install --cask cursor` |
| [Claude](https://claude.ai/download) | `brew install --cask claude` |
| [OpenShift CLI (`oc`)](https://docs.openshift.com/container-platform/latest/cli_reference/openshift_cli/getting-started-cli.html) | `brew install openshift-cli` |
| [GitHub CLI (`gh`)](https://cli.github.com) | `brew install gh` |
| [`uvx`](https://docs.astral.sh/uv/guides/tools/) (via `uv`) | `brew install uv` |
| [Python 3.10+ and pip](https://www.python.org) | `brew install python` if `python3` is missing or too old |
| [Miro](https://miro.com/apps/) | `brew install --cask miro` |
| [Google Workspace CLI (`gws`)](https://github.com/googleworkspace/cli) | `brew install googleworkspace-cli` |
| [Node.js + npm](https://nodejs.org) | `brew install node` |
| [`cloc`](https://github.com/AlDanial/cloc) | `brew install cloc` |
| [`act`](https://github.com/nektos/act) | `brew install act` |
| [Ollama](https://ollama.com) | `brew install ollama` |
| [codex-cli](https://github.com/openai/codex) | `npm install -g @openai/codex` |
| [Codexbar](https://github.com/steipete/CodexBar) | `brew install --cask steipete/tap/codexbar` |
| [Tilt](https://tilt.dev) | `brew install tilt` |
| [Podman CLI](https://podman.io) | `brew install podman` |
| [Git](https://git-scm.com) | `brew install git` if Git is missing from `PATH` |

The script is **idempotent** — re-running it is safe and will skip anything already installed.

If the installer still finds an older Python after Homebrew finishes, check
`command -v python3` and `python3 --version`. Deactivate any older virtual
environment or put Homebrew's `bin` directory first on `PATH`, then rerun the installer.

## Using Podman on macOS

Innie installs the CLI and leaves virtual machine setup to you. Run
`podman machine list` to check for an existing machine. On a fresh Mac,
create the default machine once, start it, and verify the connection.

```bash
podman machine init
podman machine start
podman info
```

If the default machine already exists, skip `init`. Start it only when stopped.

## Running Python tests with uv

For Python projects that use pytest, run this optional command from the
project root to use pytest without installing it globally.

```bash
uv run --with pytest python -m pytest tests/ -v
```

## Your first refinement

Want to add a tool to the Severed Floor? The pattern is always the same:

1. **`install.sh`** — Add a numbered, idempotent block (see existing sections for `command -v` vs `brew list --cask` patterns).
2. **`test/install.bats`** — Add install + skip tests that assert on your new log substrings.
3. **`README.md`** — Add a row to the table above.
4. **`.github/workflows/ci.yml`** — If the tool exposes a CLI, add a verify line to the E2E step. (GUI-only casks like Miro have no `command -v` binary — skip CI verification for those.)

Full orientation, a worked example, and the CI quality gates live in [CONTRIBUTING.md](CONTRIBUTING.md).

## Contributing

Contributions are welcome! See [CONTRIBUTING.md](CONTRIBUTING.md) for the employee handbook.

## Disclaimer

*Severance* and all related names, characters, and indicia are trademarks of Apple Inc. This project is not affiliated with, endorsed by, or sponsored by Apple Inc. in any way. The Severance theme is used purely for creative flavour in a personal open-source project.

## License

[MIT](LICENSE)

---

*Please enjoy all tool installations equally.*
