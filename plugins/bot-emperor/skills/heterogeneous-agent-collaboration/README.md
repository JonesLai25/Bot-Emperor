# Heterogeneous Agent Collaboration Skill (Antigravity)

此目錄提供可跨專案使用的 Antigravity Skill 原始檔，改編自 Bot-Emperor `codexSkills` commit `551ee8a1a04c316e18009abee3440f4b328bb5bd`。它支援有授權時的任務收斂、模型層級選擇、階段派工與驗收；不自行賦予派工、資源或操作授權。

## 安裝與使用

- **Plugin 安裝（推薦）**：隨 `plugins/bot-emperor/` 安裝至 `%USERPROFILE%\.gemini\config\plugins\bot-emperor\`（或專案 `.agents/plugins/bot-emperor/`），並可透過 `.agents/plugins.json` 自動發現。
- **獨立 Skill 安裝**：將 `heterogeneous-agent-collaboration/` 資料夾放入 `.agents/skills/` 或 `~/.gemini/config/skills/`，保持 `SKILL.md` 位於該資料夾根目錄且 frontmatter `name` 與資料夾名稱一致。

Antigravity 採漸進式揭露（Progressive Disclosure）；當任務涉及多階段、可獨立驗收子任務、異質模型或多智能體協作時，由 Agent 主動以 `read_file` 載入並依本 Skill 操作。簡單已收斂任務可直接完成。

## 驗證狀態

詳見 [VALIDATION.md](VALIDATION.md)。本 Antigravity 改編版僅完成結構、格式與文件一致性檢查；新 Session 完整載入、實際跨模型派工與量化成本效益尚未通過行為驗收。

槓鈴式智慧資源配置（BIA）仍為可選 **EXPERIMENTAL** 策略；效益及實際 Agent 行為尚未驗證。
