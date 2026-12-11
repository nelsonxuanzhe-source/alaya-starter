# Changelog

## v1.0.7 (2026-12-11)
- Add pre-compaction / session wrap-up workflow to `skills/memory-flow/SKILL.md` so key decisions are distilled and saved before `/compact` or switching chats.

## v1.0.6 (2026-12-11)
- Add macOS native Notification Center fallback (`osascript display notification`) in `sync.sh` when `cmux` is not running.

## v1.0.5 (2026-12-11)
- Launch `agy` with `--dangerously-skip-permissions` by default in `launch-mybrain.sh` (set `AGY_SKIP_PERMISSIONS=0` to disable).

## v1.0.4 (2026-12-11)
- Add `launch-mybrain.sh` and `make-desktop-launcher.sh` to generate `~/Desktop/Antigravity.app` locally via `osacompile`.
- Expand PATH lookup (`~/.local/bin`, `/opt/homebrew/bin`, `/usr/local/bin`, `~/.antigravity-ide/antigravity-ide/bin`) so desktop GUI launches find `agy` reliably.
- Prompt to create Desktop `Antigravity.app` automatically during `install.sh`.

## v1.0.3 (2026-12-11)
- Update `README.md` with recommended cmux installation guide (`https://cmux.com`) and linked cockpit workflows.
- Add optional `~/MyBrain/開啟工作台.command` cmux launcher when creating `~/MyBrain`.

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
