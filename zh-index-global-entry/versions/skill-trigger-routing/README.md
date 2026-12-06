Attempting to perform the InitializeDefaultDrives operation on the 'FileSystem' provider failed.
# 按需觸發改善路由：公開版本候選

狀態：版本化文件；未部署或安裝。此目錄不代表 Codex runtime 自動載入或執行。

## 來源與差異

本版本以目前公開的 [communication-grounding 入口版本](../communication-grounding/AGENTS.md) 為基線，從 Bot-Emperor `codexSkills` HEAD `88868ac84692bf6a27577175370ee5e36342c824` 取回。新增版本入口保留該已公開去識別內容，並在「Skill 觸發」增補三段：糾正或疑慮如何按需校準、方法失效時先查並採用已知解法、以及 Skills 不擴張權限的界線。另將入口開頭的版本目錄標示更新為本目錄。

完整治理文件未重複複製；本入口的各條文連結固定指向上述基線中的公開 GOVERNANCE.md，內容未修改。公開 repository 在該 HEAD 下沒有 `problem-management` Skill 路徑（API 讀取回傳 404），因此文件不建立死連結。可查到的本機副本自標版本為 v0.3.0，並稱其為從私人設計文件衍生的隔離試行；目前沒有可核實的公開權威版本或再散布授權。此版本只記錄觸發條件與邊界，沒有交付 problem-management Skill 本身；該依賴及完整路由驗收仍未完成。執行環境若已提供該 Skill，應先確認適用版本；若未提供，仍應依現有證據和授權直接採用已知修正或進行最小診斷，不把這份入口當成 Skill 本體。解除條件：負責發布者需取得權利人明確公開／再散布授權或可驗證的適用許可，然後把權威定版 Skill 增量加入目標 repository、固定連結至實際 commit，並另行驗收其觸發與 runtime 載入。

候選主機入口完整副本、私人檔案路徑、測試 prompts、原始 trace、evaluator 紀錄及本機配置均未納入。

## 驗收與限制

來源候選的小型 response-only A/B 記錄為 candidate 4/4、baseline 4/4；這四項文字結果沒有顯示可觀察的改善或退化。評估每個條件在同一上下文連續回答四個 prompt，並非四個獨立新 Session。實際 Skill 讀取／載入、工具所服務的模型身分、執行時自動發現及一般效果均未知。CASE01 的 frozen oracle 曾判 FAIL，且其適用性有疑問；不將其列為通過，也不據此宣稱行為驗收完成。

這些文件只保存有限候選和既有證據摘要，不代表新 Session 自動載入、Skill 已啟用或部署完成。請在真正目標 runtime 另行驗收這些狀態。

## 回退

本版本只新增目錄，不改動既有入口或版本。若後續採用此版本後需回退，改回 [基線 communication-grounding 入口](../communication-grounding/AGENTS.md)；若要撤下發布，使用新增 revert commit，保留分支歷史。


