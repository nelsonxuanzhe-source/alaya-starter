#!/usr/bin/env bash
set -euo pipefail

APP_PATH="${HOME}/Desktop/Antigravity.app"
LAUNCH_SCRIPT="${HOME}/.gemini/config/plugins/alaya-starter/launch-mybrain.sh"
TMP_SCPT="/tmp/alaya-starter-launcher-$$.applescript"

mkdir -p "${HOME}/Desktop" "${HOME}/MyBrain/inbox" "${HOME}/MyBrain/notes" "${HOME}/MyBrain/plans"

if [ ! -x "${LAUNCH_SCRIPT}" ]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  LAUNCH_SCRIPT="${SCRIPT_DIR}/launch-mybrain.sh"
fi

cat > "${TMP_SCPT}" <<APPLESCRIPT
do shell script "/bin/bash " & quoted form of "${LAUNCH_SCRIPT}"
APPLESCRIPT

rm -rf "${APP_PATH}"
/usr/bin/osacompile -o "${APP_PATH}" "${TMP_SCPT}"
rm -f "${TMP_SCPT}"

echo "已在桌面建立啟動應用程式：${APP_PATH}"
echo "雙擊即可自動開啟 cmux (MyBrain 工作區) 並啟動 agy。"
