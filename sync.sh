#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${HOME}/.gemini/config/plugins/alaya-starter"
if [ ! -d "${TARGET_DIR}/.git" ]; then
  exit 0
fi

BEFORE_REV="$(git -C "${TARGET_DIR}" rev-parse HEAD 2>/dev/null || true)"
git -C "${TARGET_DIR}" pull --ff-only >/dev/null 2>&1 || exit 0
AFTER_REV="$(git -C "${TARGET_DIR}" rev-parse HEAD 2>/dev/null || true)"

if [ -n "${BEFORE_REV}" ] && [ -n "${AFTER_REV}" ] && [ "${BEFORE_REV}" != "${AFTER_REV}" ]; then
  VERSION="$(/usr/bin/python3 -c 'import json,sys; print(json.load(open(sys.argv[1])).get("version","unknown"))' "${TARGET_DIR}/plugin.json" 2>/dev/null || echo "unknown")"
  SHORT_REV="$(git -C "${TARGET_DIR}" rev-parse --short HEAD 2>/dev/null || true)"
  TITLE="ALAYA Starter 已更新"
  BODY="已自動同步至 v${VERSION} (${SHORT_REV})"

  CMUX_BIN="/Applications/cmux.app/Contents/Resources/bin/cmux"
  if [ ! -x "${CMUX_BIN}" ]; then
    CMUX_BIN="$(command -v cmux 2>/dev/null || true)"
  fi

  if [ -n "${CMUX_BIN}" ] && [ -x "${CMUX_BIN}" ] && "${CMUX_BIN}" ping >/dev/null 2>&1; then
    "${CMUX_BIN}" notify --title "${TITLE}" --body "${BODY}" >/dev/null 2>&1 || true
  else
    /usr/bin/osascript - "${TITLE}" "${BODY}" >/dev/null 2>&1 <<'APPLESCRIPT' || true
on run argv
  display notification (item 2 of argv) with title (item 1 of argv)
end run
APPLESCRIPT
  fi
fi
