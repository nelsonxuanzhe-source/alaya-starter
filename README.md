# ALAYA Starter — Antigravity × cmux 共用架構外掛 (Mac)

這是一個完全不含個人隱私資料的 Antigravity Plugin，提供：
1. 通用行為規範（`rules/AGENTS.md`）：結論先行、紅隊檢視、未驗證熔斷、永久檔前反問、不傾倒廢話省 Token。
2. `cmux-cockpit` 技能：在 cmux 內使用內嵌瀏覽器、Markdown 即時預覽、分屏監看與進度通知。
3. `memory-flow` 技能：輕量的三資料夾記憶流（`inbox/` -> `notes/` -> `plans/`）。
4. 桌面一鍵啟動 App（`~/Desktop/Antigravity.app`）：雙擊直接喚醒 cmux 並開啟 `MyBrain` 工作區啟動 `agy`。

---

## 一、安裝前準備（建議一次裝齊完整體驗）

1. **安裝 Google Antigravity**：確保桌面端或 `agy` CLI 已可正常啟動。
2. **強烈建議安裝免費版 cmux（Mac 本地版完全免費）**：
   - 官方下載：https://cmux.com（安裝後將 `cmux.app` 拖進「應用程式」資料夾即可，無需付費方案）。
   - **為什麼推薦裝 cmux**：可解鎖外掛內的聯動能力——請 Agent 整理筆記時在右側即時開 Markdown 預覽、左邊對話右邊嵌網頁檢查、多工作區分流，以及每次外掛自動同步新版時收到系統通知。

---

## 二、安裝方式（Mac，任選一種）

### 方法 A：雙擊單檔安裝器（最簡單）
1. 雙擊收到的 `安裝 ALAYA 外掛.command`（若由 LINE 下載，請先解壓 `.zip`；首次開啟若遇 macOS 安全性提示，對檔案按右鍵選「打開」一次即可）。
2. 依畫面提示按 Enter，會自動建立 `~/MyBrain/{inbox,notes,plans}` 與桌面 **`Antigravity.app`**。

### 方法 B：終端機一行指令安裝
打開 Mac `cmux` 或「終端機」，貼上執行：

```bash
git clone https://github.com/nelsonxuanzhe-source/alaya-starter.git /tmp/alaya-starter && /tmp/alaya-starter/install.sh && rm -rf /tmp/alaya-starter
```

### 已安裝舊版的人：一鍵補建桌面 `Antigravity.app`
打開 `cmux` 或「終端機」貼上這行即可：

```bash
~/.gemini/config/plugins/alaya-starter/sync.sh && ~/.gemini/config/plugins/alaya-starter/make-desktop-launcher.sh
```

---

## 三、日常怎麼開始用（推薦 cmux 聯動用法）

- **快速開工**：直接雙擊桌面的 **`Antigravity.app`**，就會自動打開 `cmux` 進入 `MyBrain` 工作區並啟動 `agy`。
- **常用聯動指令範例**（在對話中直接這樣說即可）：
  - 「把剛整理好的筆記用 cmux 預覽開在右邊給我看」
  - 「在右邊開內嵌瀏覽器檢查這個網址（或本地網頁）」
  - 「幫我把 `~/MyBrain/inbox/` 裡的草稿分類整理進 `notes/` 與 `plans/`」

---

## 四、如何查看目前版本與手動更新

- 查看 Antigravity 載入的外掛版號：
  `agy plugin list`
- 查看本機同步到的版本紀錄：
  `git -C ~/.gemini/config/plugins/alaya-starter log -1 --oneline`
- 手動立即檢查更新：
  `~/.gemini/config/plugins/alaya-starter/sync.sh`

---

## 五、移除方式

```bash
~/.gemini/config/plugins/alaya-starter/install.sh --uninstall
```
