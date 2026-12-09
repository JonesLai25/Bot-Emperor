# 中文索引與按需載入憲章入口：去識別候選

狀態：供審閱的公開副本。這不是現行本機入口的逐字副本，也未安裝、發布或部署。此工作只建立候選檔案，沒有修改正式設定。

## 檔案與來源

- [`AGENTS.md`](AGENTS.md)：以已部署本機入口為底稿，保留中文常駐索引、載入規則及通用工作經驗，移除或泛化本機識別資料與個人化配置。
- [`GOVERNANCE.md`](GOVERNANCE.md)：Bot-Emperor 正式治理文件的原樣副本。來源為 [`JonesLai25/Bot-Emperor` `main` commit `dd84feafc6214c10546cd1611e2803a247d3101f`](https://github.com/JonesLai25/Bot-Emperor/tree/dd84feafc6214c10546cd1611e2803a247d3101f)。檔案 SHA-256：`687753ada7c4045eead2d2e41b6a31f88796973604f5f78dc0279b0997ebf77d`。
- 除另行標示者外，索引所連結的 Skills 固定於 [`JonesLai25/Bot-Emperor` `codexSkills` commit `7bb4c5510661c4bbccb76881da40fb475446bf22`](https://github.com/JonesLai25/Bot-Emperor/tree/7bb4c5510661c4bbccb76881da40fb475446bf22)。Problem Management v0.3.0 是獨立固定版本例外，固定於 [commit `c1a1f92e00d059d1b0363b24be1fe251a65fe44a`](https://github.com/JonesLai25/Bot-Emperor/tree/c1a1f92e00d059d1b0363b24be1fe251a65fe44a)。連結只提供來源定位；不表示 Skill 已載入或自動啟用。

## 與來源入口的差異

來源入口 `AGENTS.md` SHA-256：`7c78807ca9143c1a2a400c1678aa954cd43ca1ad2fe65803a4a30743f8303b64`。本去識別副本 SHA-256：`2d12f55998839cb540a25cbf5407025153bfaccbdfd660c7076bbdb6a28a090`。

核心 P01–P23 索引、G 路由、條文原編號與適用範圍，以及 Skill 使用情境均保留。差異只在下列本機補充：

- 移除絕對本機路徑，改用隨附治理文件及權威原文的相對／一般描述。
- 去除特定通知窗口名稱、thread UUID 及門檻數字；保留核實通知路徑、授權及分階段回執的原則。
- 刪除本機專屬模型名稱與角色配置；保留確定性工具優先，以及依品質、安全、授權和總成本選擇資源的原文通用部分。
- 將組織專屬標籤泛化；其餘通用故障處理、視窗焦點保護、交付對齊及載入指引仍在候選中。

這是明確的去識別差異說明，不宣稱完整呈現所有私人本機補充，也不授予任何新權限。發布前仍應審閱實際 diff 和目標專案的適用範圍。

## 驗收範圍與限制

新 Session 是否自動載入入口、是否按需讀取完整相關條文，尚未驗證。此候選的 `AGENTS.md` hash 為 `2d12f559…`，沒有在此版本上執行行為 CI；不得把先前候選的結果直接當成此版本通過。

既有 v0.4.1 候選紀錄僅供區分基準：靜態結構檢查曾通過；CI-01 的有限 PASS 是修正前 `AGENTS.md` hash `cb96a83b…`；CI-02 v1 情境／oracle 無效，不計通過；CI-02 v2 首輪 FAIL，後續 D1 候選 hash `d1b0847a…` 在凍結情境由新 Agent 回歸通過。這些結果不能證明本去識別副本、平台自動注入、全平台行為等效或節省比例。原始 trace 未隨本包收錄。

若日後部署後需回退，使用部署前保留的原始 `AGENTS.md` 與 `GOVERNANCE.md` 備份還原；本包不是備份，也不含回退指令或已修改的正式設定。

## 快速檢查

- `AGENTS.md` 的 P01–P23 索引與 G 路由應能連到隨附 `GOVERNANCE.md`。
- `GOVERNANCE.md` SHA-256 應為 `687753ada7c4045eead2d2e41b6a31f88796973604f5f78dc0279b0997ebf77d`。
- 所有行為與部署驗收均須以實際目標 Session 和正式工作路徑另行確認。