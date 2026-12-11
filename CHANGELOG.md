# Changelog

## v1.0.2 (2026-12-11)
- Fix `xcode-select -p` check in `install.sh` and `.command` installer so macOS `/usr/bin/git` stub does not fool the git check.
- Guard `clear || true` against non-interactive shells under `set -euo pipefail`.
- Default `~/MyBrain/{inbox,notes,plans}` creation prompt to `[Y/n]` and print friendly notice if `cmux.app` is not yet installed.

## v1.0.1 (2026-12-11)
- Add `sync.sh` background updater with `cmux notify` alert when a new commit is pulled.
- Set default repository URL in `install.sh` and print installed plugin version + commit hash.
- Add standalone double-click Mac installer `安裝 ALAYA 外掛.command` and `CHANGELOG.md`.

## v1.0.0 (2026-12-11)
- Initial zero-PII universal Antigravity plugin (`rules/AGENTS.md`, `skills/cmux-cockpit`, `skills/memory-flow`).
- Mac `install.sh` with `LaunchAgent` 4-hour automatic `git pull --ff-only`.
