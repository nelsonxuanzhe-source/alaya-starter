---
name: cmux-cockpit
description: >-
  Use when running inside cmux on macOS to inspect web pages in embedded browser panes,
  view live-updating Markdown notes or plans, monitor background logs in split panes,
  or display workspace progress bars and notifications.
---

# cmux Cockpit Workflow

When running inside `cmux` (`CMUX_WORKSPACE_ID` is set), prefer native `cmux` commands over heavy screen-scraping scripts or switching back and forth between unrelated apps.

## Quick Context

- Inspect current window, workspace, pane, and surface IDs:
  `cmux identify --json`
- Reload Ghostty (`~/.config/ghostty/config`) and `cmux.json` config in place:
  `cmux reload-config`

## Embedded Browser Inspection

1. Open a browser pane alongside your terminal (`--focus false` keeps terminal focus):
   `cmux new-pane --type browser --direction right --url "<url>" --focus false`
2. Inspect interactive elements and page state:
   `cmux browser --surface <surface_ref> snapshot --interactive`
3. Run `cmux browser --help` for click, fill, screenshot, and console commands.

## Live Markdown Previews

- Open a Markdown note or plan with automatic live reload when edited on disk:
  `cmux markdown open <path> --direction right --focus false`

## Split Terminal & Log Monitoring

- Spawn a command or log tail in a side split:
  `cmux new-split right --command "<command>" --focus false`
- Read text directly from another terminal surface:
  `cmux read-screen --surface <surface_ref>`

## Progress Bars & Notifications

- Update workspace sidebar progress (`0.0` to `1.0`):
  `cmux set-progress 0.5 --label "Working..."`
- Send notification banner and sidebar badge:
  `cmux notify --title "<title>" --body "<summary>"`
