#!/usr/bin/env bash
set -euo pipefail

export PATH="${HOME}/.local/bin:/opt/homebrew/bin:/usr/local/bin:${HOME}/.antigravity-ide/antigravity-ide/bin:${PATH:-/usr/bin:/bin:/usr/sbin:/sbin}"

TARGET_DIR="${1:-${HOME}/MyBrain}"
mkdir -p "${TARGET_DIR}"

CMUX_BIN="/Applications/cmux.app/Contents/Resources/bin/cmux"
if [ ! -x "${CMUX_BIN}" ]; then
  CMUX_BIN="$(command -v cmux 2>/dev/null || true)"
fi

AGY_BIN="$(command -v agy 2>/dev/null || true)"
if [ -z "${AGY_BIN}" ]; then
  for cand in "${HOME}/.local/bin/agy" "/opt/homebrew/bin/agy" "/usr/local/bin/agy" "${HOME}/.antigravity-ide/antigravity-ide/bin/agy"; do
    if [ -x "${cand}" ]; then
      AGY_BIN="${cand}"
      break
    fi
  done
fi

AGY_FLAGS=""
if [ "${AGY_SKIP_PERMISSIONS:-1}" != "0" ]; then
  AGY_FLAGS="--dangerously-skip-permissions"
fi

if [ -n "${AGY_BIN}" ]; then
  LAUNCH_CMD="export PATH=\"${HOME}/.local/bin:/opt/homebrew/bin:/usr/local/bin:${HOME}/.antigravity-ide/antigravity-ide/bin:\$PATH\"; cd '${TARGET_DIR}' && exec '${AGY_BIN}' ${AGY_FLAGS}"
else
  LAUNCH_CMD="cd '${TARGET_DIR}'; echo '尚未偵測到 agy 指令，請先確認 Antigravity CLI 已安裝。'; exec \"\${SHELL:-/bin/zsh}\""
fi

if [ -n "${CMUX_BIN}" ] && [ -x "${CMUX_BIN}" ]; then
  if ! "${CMUX_BIN}" ping >/dev/null 2>&1; then
    open -a "/Applications/cmux.app"
    for _ in $(seq 1 50); do
      if "${CMUX_BIN}" ping >/dev/null 2>&1; then
        break
      fi
      sleep 0.2
    done
  else
    open -a "/Applications/cmux.app"
  fi

  if "${CMUX_BIN}" ping >/dev/null 2>&1; then
    if ! "${CMUX_BIN}" workspace create --name "MyBrain" --cwd "${TARGET_DIR}" --command "${LAUNCH_CMD}" --focus true >/dev/null 2>&1; then
      "${CMUX_BIN}" new-window >/dev/null 2>&1 || true
      "${CMUX_BIN}" workspace create --name "MyBrain" --cwd "${TARGET_DIR}" --command "${LAUNCH_CMD}" --focus true >/dev/null 2>&1 || true
    fi
    exit 0
  fi
fi

# Fallback to Terminal.app if cmux is not installed
osascript - "${TARGET_DIR}" "${AGY_BIN}" "${AGY_FLAGS}" <<'APPLESCRIPT'
on run argv
  set targetDir to item 1 of argv
  set agyBin to item 2 of argv
  set agyFlags to item 3 of argv
  tell application "Terminal"
    activate
    if agyBin is not "" then
      do script "cd " & quoted form of targetDir & " && exec " & quoted form of agyBin & " " & agyFlags
    else
      do script "cd " & quoted form of targetDir & " && echo '尚未偵測到 agy 指令'"
    end if
  end tell
end run
APPLESCRIPT
