# ALAYA Starter — Antigravity × cmux 共用架構外掛 (Mac)

這是一個完全不含個人隱私資料的 Antigravity Plugin，提供：
1. 通用行為規範（`rules/AGENTS.md`）：結論先行、紅隊檢視、未驗證熔斷、永久檔前反問、不傾倒廢話省 Token。
2. `cmux-cockpit` 技能：在 cmux 內使用內嵌瀏覽器、Markdown 即時預覽、分屏監看與進度通知。
3. `memory-flow` 技能：輕量的三資料夾記憶流（`inbox/` -> `notes/` -> `plans/`）。

---

## 一、發佈者（第一次推上 GitHub）

```bash
cd ~/Desktop/"ALAYA 分享"/alaya-starter
git remote add origin https://github.com/<你的帳號>/alaya-starter.git
git push -u origin main
```

---

## 二、使用者（姐夫的 Mac 一鍵安裝與自動更新）

打開「終端機」或 `cmux`，貼上以下指令（把 `<你的帳號>` 換成真實 GitHub 帳號）：

```bash
git clone https://github.com/<你的帳號>/alaya-starter.git /tmp/alaya-starter && /tmp/alaya-starter/install.sh --repo https://github.com/<你的帳號>/alaya-starter.git && rm -rf /tmp/alaya-starter
```

安裝完成後會自動達成兩件事：
1. 安裝外掛至 `~/.gemini/config/plugins/alaya-starter`，所有資料夾開啟 Antigravity 都會自動生效。
2. 建立 Mac 背景自動同步（每次開機登入與每 4 小時自動 `git pull --ff-only`）。以後只要原作者推送更新，你這邊就會自動同步到最新版。

---

## 三、移除方式

```bash
~/.gemini/config/plugins/alaya-starter/install.sh --uninstall
```
