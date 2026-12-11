# ALAYA Starter — Antigravity × cmux 共用架構外掛 (Mac)

這是一個完全不含個人隱私資料的 Antigravity Plugin，提供：
1. 通用行為規範（`rules/AGENTS.md`）：結論先行、紅隊檢視、未驗證熔斷、永久檔前反問、不傾倒廢話省 Token。
2. `cmux-cockpit` 技能：在 cmux 內使用內嵌瀏覽器、Markdown 即時預覽、分屏監看與進度通知。
3. `memory-flow` 技能：輕量的三資料夾記憶流（`inbox/` -> `notes/` -> `plans/`）。

---

## 一、使用者安裝方式（Mac，任選一種）

### 方法 A：雙擊單檔安裝器（最簡單）
直接雙擊收到的 `安裝 ALAYA 外掛.command`（若系統詢問是否允許執行，右鍵「打開」即可），依畫面提示操作即完成安裝。

### 方法 B：終端機一行指令安裝
打開 Mac「終端機」或 `cmux`，貼上執行：

```bash
git clone https://github.com/nelsonxuanzhe-source/alaya-starter.git /tmp/alaya-starter && /tmp/alaya-starter/install.sh && rm -rf /tmp/alaya-starter
```

安裝完成後會自動達成：
1. 安裝外掛至 `~/.gemini/config/plugins/alaya-starter`，任何工作目錄開 Antigravity 都會自動生效。
2. 啟用 Mac 背景自動同步（每次登入與每 4 小時自動 `git pull --ff-only`；若有拉到新版且已開啟 cmux，會送出更新通知）。

---

## 二、如何查看目前版本與手動更新

- 查看 Antigravity 載入的外掛版號：
  `agy plugin list`
- 查看本機同步到的版本紀錄：
  `git -C ~/.gemini/config/plugins/alaya-starter log -1 --oneline`
- 手動立即檢查更新：
  `~/.gemini/config/plugins/alaya-starter/sync.sh`

---

## 三、移除方式

```bash
~/.gemini/config/plugins/alaya-starter/install.sh --uninstall
```
