# 中文索引與共用協作／資源入口：resource-collaboration

狀態：版本化公開候選。此目錄是既有公開入口的泛化更新，不是本機部署版的逐字副本。它未安裝，也未證明 Codex 新 Session 會載入或遵循；沒有在此版本上驗證實際行為或成本效益。原 `zh-index-global-entry/` 快照保持不變。

本目錄內的 `AGENTS.md` 在本 repository 中僅作為 `versions/resource-collaboration/` 的版本材料，不是 repository 根入口，也不適用於其他路徑。若要部署到其他 runtime 位置，須另行授權並驗證其實際載入與適用範圍。

## 檔案與來源

- [`AGENTS.md`](AGENTS.md)：以既有公開去識別入口為底稿，保留憲章索引和原有限制；加入單一責任窗口與適度分解的簡短入口提示、resource-aware-dispatch 使用情境，以及明確採用 AGTF Core 時參照共用 Skills 的說明。所有共用 Skill 連結固定於 [`JonesLai25/Bot-Emperor` `codexSkills` commit `3e1011ec18557417b81ce97efeadba49681a5fb7`](https://github.com/JonesLai25/Bot-Emperor/tree/3e1011ec18557417b81ce97efeadba49681a5fb7)。連結只定位來源，不代表自動載入或啟用。
- [`GOVERNANCE.md`](GOVERNANCE.md)：與既有公開入口完全相同的治理原文，來源 `JonesLai25/Bot-Emperor` `main` commit `dd84feafc6214c10546cd1611e2803a247d3101f`；SHA-256 `687753ada7c4045eead2d2e41b6a31f88796973604f5f78dc0279b0997ebf77d`。
- [`README.md`](README.md)：本版本範圍、來源、變更和限制。

## 本版本更新

1. 在 `AGENTS.md` 中摘要保留單一責任窗口；只有具可獨立驗收的工作且效益足以抵銷協調、資源競爭與驗收成本時才分工。簡單或已收斂任務可直接完成。
2. 在相關情境下，透過不可變連結參照通用協作 Skill 與新增的資源派工 Skill。資源選擇仍需本任務的授權、目前可用性及驗收證據；目錄或先前成功不會授權或證明目前可用。
3. AGTF Core 保持明確 opt-in。只有使用者明確採用時才使用 Core；需要協作或選資時才參照 Core 連出的共用 Skills。引用不啟用 AGTF、授予權限或保證載入。
4. 保留舊的 `zh-index-global-entry/AGENTS.md`、README 及其 `7bb4c551...` immutable pins，沒有靜默改寫舊版。

`AGENTS.md` 的來源是既有公開入口 commit `a127aa8945b7ff8cce9670ae09d40b9b91a27714` 中的 `zh-index-global-entry/AGENTS.md`，並經本版本所述泛化更新；該公開來源檔 SHA-256 為 `2d12f55998839cb540a25cbf5407025153bfaccbdfd660c7076bbdb6a28a090`。本版 `AGENTS.md` SHA-256 為 `8b32db3f4b26ea76b9fc0be2ebb472812266487e7249deaf6db465c973cad201`；治理檔 SHA-256 為 `687753ada7c4045eead2d2e41b6a31f88796973604f5f78dc0279b0997ebf77d`，保持位元完全一致。

## 驗收範圍與限制

- 舊版目錄保持不變；新資料夾只有此版本的入口、治理原文與 README。父層 `.gitattributes` 將 `AGENTS.md` 和 `GOVERNANCE.md` 標為 `-text`，README 使用 LF。
- 本地檢查涵蓋來源雜湊、治理位元一致性、不可變 Skill URL、相對文件連結和去識別掃描。這不代表新 Session 自動載入、runtime 行為、實際分工、模型路由或成本效益已驗證。
- 資源派工 Skill 內含截至 2026-12-02 的 OpenAI API 價格示例；做實際決策前須依該文件指示重新核對官方來源。API 清單價不表示 Codex/ChatGPT 方案費用、權限或實際用量。
- 本次不執行正式部署、不修改全域設定，也不改動 `GOVERNANCE.md`。未新增或推定額外授權。