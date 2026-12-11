#!/usr/bin/env bash
set -euo pipefail

# ALAYA Starter Plugin Installer & Auto-Sync Setup (macOS)

PLUGIN_NAME="alaya-starter"
PLUGINS_DIR="${HOME}/.gemini/config/plugins"
TARGET_DIR="${PLUGINS_DIR}/${PLUGIN_NAME}"
PLIST_ID="com.alaya.starter-sync"
PLIST_PATH="${HOME}/Library/LaunchAgents/${PLIST_ID}.plist"
LOG_PATH="${HOME}/.gemini/config/alaya-starter-sync.log"
REPO_URL="${ALAYA_STARTER_REPO:-}"

usage() {
  cat <<USAGE
用法：
  ./install.sh [--repo <GitHub_Repo_URL>] [--uninstall]

選項：
  --repo <url>   指定 GitHub 倉庫網址，安裝並啟用背景自動更新
  --uninstall    移除本機外掛與自動更新排程
  -h, --help     顯示說明
USAGE
}

while [ $# -gt 0 ]; do
  case "$1" in
    --repo)
      REPO_URL="${2:-}"
      shift 2
      ;;
    --uninstall)
      launchctl bootout "gui/$(id -u)/${PLIST_ID}" >/dev/null 2>&1 || true
      rm -f "${PLIST_PATH}"
      rm -rf "${TARGET_DIR}"
      echo "已移除 ${PLUGIN_NAME} 外掛與背景自動更新排程。"
      exit 0
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "未知參數：$1"
      usage
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -z "${REPO_URL}" ] && [ -d "${SCRIPT_DIR}/.git" ]; then
  REPO_URL="$(git -C "${SCRIPT_DIR}" remote get-url origin 2>/dev/null || true)"
fi

mkdir -p "${PLUGINS_DIR}"

if [ -n "${REPO_URL}" ]; then
  if ! command -v git >/dev/null 2>&1; then
    echo "錯誤：找不到 git，請先安裝 Xcode Command Line Tools (xcode-select --install)。"
    exit 1
  fi
  if [ -d "${TARGET_DIR}/.git" ]; then
    echo "正在更新現有的 ${PLUGIN_NAME}..."
    git -C "${TARGET_DIR}" pull --ff-only
  else
    rm -rf "${TARGET_DIR}"
    echo "正在從 ${REPO_URL} 下載 ${PLUGIN_NAME}..."
    git clone "${REPO_URL}" "${TARGET_DIR}"
  fi

  mkdir -p "${HOME}/Library/LaunchAgents"
  cat > "${PLIST_PATH}" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>${PLIST_ID}</string>
    <key>ProgramArguments</key>
    <array>
        <string>/usr/bin/git</string>
        <string>-C</string>
        <string>${TARGET_DIR}</string>
        <string>pull</string>
        <string>--ff-only</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>StartInterval</key>
    <integer>14400</integer>
    <key>StandardOutPath</key>
    <string>${LOG_PATH}</string>
    <key>StandardErrorPath</key>
    <string>${LOG_PATH}</string>
</dict>
</plist>
PLIST

  launchctl bootout "gui/$(id -u)/${PLIST_ID}" >/dev/null 2>&1 || true
  launchctl bootstrap "gui/$(id -u)" "${PLIST_PATH}"
  echo "已啟用背景自動更新（每次登入與每 4 小時自動 git pull）。"
else
  if [ "${SCRIPT_DIR}" != "${TARGET_DIR}" ]; then
    rm -rf "${TARGET_DIR}"
    cp -R "${SCRIPT_DIR}" "${TARGET_DIR}"
  fi
  echo "提示：未偵測到 GitHub 遠端網址，已採用本機複製安裝（不含自動遠端更新）。"
  echo "若要啟用自動更新，請改用：./install.sh --repo <GitHub_Repo_URL>"
fi

echo ""
echo "是否同時在家目錄建立輕量個人筆記資料夾 ~/MyBrain/{inbox,notes,plans}？"
read -r -p "輸入 y 建立，直接按 Enter 略過 [y/N]: " create_brain
if [[ "${create_brain:-}" =~ ^[Yy]$ ]]; then
  mkdir -p "${HOME}/MyBrain/inbox" "${HOME}/MyBrain/notes" "${HOME}/MyBrain/plans"
  echo "已建立：${HOME}/MyBrain/{inbox,notes,plans}"
fi

echo ""
echo "安裝完成！外掛路徑：${TARGET_DIR}"
echo "請重新開啟 Antigravity 對話即可生效。"
