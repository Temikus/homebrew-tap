# temikus/tap

[![CI](https://github.com/temikus/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/temikus/homebrew-tap/actions/workflows/ci.yml)
[![License](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](LICENSE)

General-purpose Homebrew tap for miscellaneous tools I want to keep for myself and share with others.

## Install

```bash
brew tap temikus/tap
brew install temikus/tap/<formula>
```

Or without tapping first:

```bash
brew install temikus/tap/<formula>
```

Recent Homebrew versions ask you to trust a third-party tap before installing from it:

```bash
brew trust temikus/tap
```

## Formulae

| Formula | Version | Description | Install |
|---------|---------|-------------|---------|
| [ds4](https://github.com/antirez/ds4) | v0.0.20261103.1555 | DeepSeek V4, GLM and Qwen local inference engine for Apple Silicon | `brew install temikus/tap/ds4` |
| [fx](https://github.com/vercel-labs/fx) | v0.0.18 | Tiny, open, embeddable, native coding agent | `brew install temikus/tap/fx` |
| [herdr-core](https://herdr.dev) | v0.1.22 | Run programs and coding agents in terminals that stay alive | `brew install temikus/tap/herdr-core` |
| [maki](https://maki.sh) | v0.7.4 | AI coding agent for the terminal, extendable by neovim-like Lua plugins | `brew install temikus/tap/maki` |
| [open-claude-artifacts](https://github.com/maxritter/open-claude-artifacts) | v2.0.0 | CLI and agent skills to create, render and sync Claude Artifacts | `brew install temikus/tap/open-claude-artifacts` |
| [openrig](https://openrig.dev) | v0.7.26 | Persistent teams of Claude Code, Codex and Pi agents with shared context | `brew install temikus/tap/openrig` |

## Casks

| Cask | Version | Description | Install |
|------|---------|-------------|---------|
| [agent-orchestrator](https://useao.dev/) | v0.15.8 | Run and supervise teams of coding agents | `brew install --cask temikus/tap/agent-orchestrator` |
| [opendeck](https://github.com/nekename/OpenDeck) | v2.14.3 | Stream Deck software with support for Elgato plugins | `brew install --cask temikus/tap/opendeck` |
| [openrig-app](https://github.com/Temikus/openrig-app) | v0.3.1 | See what each agent seat in an OpenRig rig is doing and act on it | `brew install --cask temikus/tap/openrig-app` |

## Maintenance

Requires [`just`](https://github.com/casey/just):

| Command | What it does |
| --- | --- |
| `just audit [FORMULA]` | `brew audit --strict --online` against formula(s) |
| `just install FORMULA` | Install from local formula file |
| `just test FORMULA` | Run the formula's `test do` block |
| `just check FORMULA` | Install, test, and uninstall |
| `just style` | Lint the tap the way CI does |
| `just bump FORMULA` | Rewrite formula for latest upstream release |
| `just verify-bump FORMULA` | Check bump script reproduces pinned formula exactly |
| `just audit-cask CASK` | `brew audit --cask --strict --online` for arm and intel |
| `just check-cask CASK` | Install and uninstall a cask |
| `just bump-cask CASK` | Rewrite cask for latest upstream release |
| `just verify-bump-cask CASK` | Check bump script reproduces pinned cask exactly |
| `just generate-readme` | Regenerate this README from formulae and casks |
| `just audit-all` | Audit all formulae |

## CI / Automation

- **CI** (`.github/workflows/ci.yml`): Runs on every push/PR — syntax check, style, audit, test on macOS 26/27 + Ubuntu, cask audit and install on macOS 27
- **Auto-bump** (`.github/workflows/autobump.yml`): Daily check for upstream formula and cask updates, opens PRs
- **Scheduled** (`.github/workflows/scheduled.yml`): Weekly full audit
- **Security** (`.github/workflows/security.yml`): Secret scanning, dependency review

## License

The tap is Apache-2.0. Individual formulae retain their upstream licenses.

