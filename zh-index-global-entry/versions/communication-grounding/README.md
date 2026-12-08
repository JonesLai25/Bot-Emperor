# 中文索引與共用協作／資源／溝通對齊入口：communication-grounding

狀態：待審閱的版本化候選。本目錄只保存一版 Agent 入口材料，不是 repository 根入口，也不適用於其他路徑；未安裝、未啟用，也未證明 Codex 新 Session 會讀取或自動載入。

## 檔案與來源

- [`AGENTS.md`](AGENTS.md)：由前一份 [`resource-collaboration` 版本入口](../resource-collaboration/AGENTS.md)衍生；保留該版治理索引與五個已固定版本的 Skill 連結，僅新增一條按需使用溝通與認知對齊 Skill 的入口提示。
- [`GOVERNANCE.md`](GOVERNANCE.md)：沿用前版治理原文，SHA-256 `687753ada7c4045eead2d2e41b6a31f88796973604f5f78dc0279b0997ebf77d`。
- [`communication-grounding/SKILL.md`](../../../communication-grounding/SKILL.md)：本 Skill 位於 repository 根層 [`communication-grounding/`](../../../communication-grounding/)，固定於 Bot-Emperor `codexSkills` commit `0496e2daea28080c8c82bc7e0c01f18c9c2283f2`；SHA-256 `11A841192A39911BBC2E164FE8727336F8DD6C198AC6DA88FBEB2A47A95F30DD`。
- [`README.md`](README.md)：說明此版本的差異、驗收界線與回退方式。

## 本版本更新

1. 在「Skills 的使用情境」新增短句「求同辨異，覆誦校準；知其所需，共識足用即行。」，僅在需求、方向、授權、驗收或交接的理解差異足以改變行動時才指向新 Skill；清楚且低風險的例行工作直接完成。
2. 新 Skill 連結固定至上述明確 commit。它是參照，不表示 Skill 已載入、自動注入、啟用或授予權限。
3. 原有五個 Skill 連結與原治理文件保持不變；沒有改動既有 `zh-index-global-entry/AGENTS.md`、`versions/resource-collaboration/` 或 `GOVERNANCE.md`。

本版本 `AGENTS.md` SHA-256：`7333AFB99B69F15DEB00EEC4152F8C97A407196567E2ED2D4FC451218982F36C`。前版來源入口 `AGENTS.md` SHA-256：`8B32DB3F4B26EA76B9FC0BE2EBB472812266487E7249DEAF6DB465C973CAD201`。

## 驗收範圍與限制

- CI-01 與 CI-02 clean run 003 僅在凍結的本機 fixture 範圍通過；較早受污染或證據不足的 CI-02 結果不計為通過。Fixture、oracle 與 trace 不在本候選中，因此無法由此 package 獨立重現該有限結果。
- CI 結果不證明一般可靠性、此版本入口的行為、平台自動注入或新 Session 自動載入。自動載入仍未驗證。
- 這是入口與 Skill 的版本化材料，不是安裝包或部署；不得以存在於 repository 推定實際採用。
- 除另有註明外，此候選沿用 repository 根目錄 [CC BY 4.0 授權](../../../LICENSE)。

## 回退

此新增版本不改變正式入口。若下游採用後需回退，可改回前一版 `versions/resource-collaboration/`，並移除新增 Skill 參照。若已發布，透過新增 revert commit 還原這兩筆增量提交，不改寫分支歷史。
