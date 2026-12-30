# Bot-Emperor — Antigravity 規格適配說明（`antigrivitySkills` 分支）

本分支（`antigrivitySkills`）基於 `JonesLai25/Bot-Emperor` `main`（commit `0e1a8fe3001c974c6ac2b1af6660eea32ff5b5d0`，包含 `codexSkills` commit `551ee8a1a04c316e18009abee3440f4b328bb5bd`），在不更動既有 `GOVERNANCE.md`、`PBT.md`、`HISTORY.md` 與 Codex 原始檔案的前提下，**以純增量方式**提供可直接在本機 Antigravity（Windows）套用的原生 Plugin、規則入口、離線治理參考與 11 項 Skills。

## 一、為何需要從 Codex 改寫為 Antigravity 規格？

對照 Antigravity 官方自訂系統規範（`agy-customizations`、`plugin`）與 Codex `codexSkills` 內容，共有六項關鍵規格差異已在本分支完成適配：

| 項目 | Codex (`codexSkills`) | Antigravity (`antigrivitySkills`) 適配方式 |
|---|---|---|
| **打包與可逆部署** | 鬆散放置於 `~/.codex/AGENTS.md` 與 `~/.codex/skills/` | 打包為單一原生 Plugin [`plugins/bot-emperor/`](plugins/bot-emperor/)（含合法 `plugin.json`），搭配工作區 [`.agents/plugins.json`](.agents/plugins.json) 與 Windows 安裝腳本 [`scripts/install-antigravity.ps1`](scripts/install-antigravity.ps1)，可於本機單鍵開關或完整回退。 |
| **規則檔 24 KB 硬上限與 AGTF 掛載** | `zh-index-global-entry/versions/wsl-access-boundary/AGENTS.md` 達 **26,080 bytes**、`service-role-link` 達 **24,515 bytes**；`agtf-core` 無執行時啟動勾點 | Antigravity 對單一規則檔設 **24,000 bytes（24 KB）硬上限**（超過會按行靜默截斷）。新版 [`plugins/bot-emperor/rules/AGENTS.md`](plugins/bot-emperor/rules/AGENTS.md) 保留完整中文憲章索引並常駐納入 `agtf-core` 核心責任與最小驗收契約（嚴格低於 24 KB、無 frontmatter），搭配 [`plugins/bot-emperor/hooks.json`](plugins/bot-emperor/hooks.json) 的 `SessionStart` 完整性預檢（驗證 `GOVERNANCE.md` 與 `agtf-core/MANIFEST.sha256`，僅回報 `DEGRADED`/`BLOCKED`，絕不自動放行 `READY`）。 |
| **離線沙箱按需讀取** | `AGENTS.md` 條文連結指向外部 GitHub blob URL（無網路沙箱無法直接讀取） | 將正式基準 [`GOVERNANCE.md`](plugins/bot-emperor/references/GOVERNANCE.md)（SHA-256 `687753ada7c4045eead2d2e41b6a31f88796973604f5f78dc0279b0997ebf77d`）與兩份候選補充獨立隨附於 `plugins/bot-emperor/references/`，在標準無網路沙箱內可直接用 `read_file` 局部讀取，同時維持正式基準與候選補充的清晰邊界。 |
| **Skill 單層掃描與命名規則** | `agtf-session-startup-post/candidate-0.1.1/SKILL.md` 為巢狀目錄且 `name: agtf-core` 與目錄名不符；部分文件使用 `$skill-name` 語法 | Antigravity 的 `skills/` 僅掃描**單層目錄**，且 `SKILL.md` YAML frontmatter 的 `name` 必須與資料夾名稱完全一致。已將 11 項 Skills 平整配置於 `plugins/bot-emperor/skills/<name>/SKILL.md`，並整合 AGTF Core + Session Startup POST v0.1.1 至 `skills/agtf-core/`（含 [`adapters/antigravity.md`](plugins/bot-emperor/skills/agtf-core/adapters/antigravity.md)）。 |
| **多代理與 SubAgent 角色設定** | 使用 Codex 的 `spawn_agent`、`fork_turns`、`wait_agent`、`followup_task`、固定模型名（`6.0 Luna` / `6.1 SOL`）及未附帶的外部 Skill 名稱，無靜態 SubAgent 定義 | 映射為 Antigravity 原生原語：`invoke_subagent`、`define_subagent`、`send_message`、`manage_subagents`、`run_workflow`、反應式喚醒、`schedule`、`ask_question`，並於 [`plugins/bot-emperor/agents/`](plugins/bot-emperor/agents/agtf-executor.md) 正式註冊 3 個原生靜態 SubAgent（`agtf-executor`、`agtf-advisor`、`agtf-reviewer`），以 `tools:` 明確限定唯讀／驗收／執行工具邊界且不寫死模型名。 |
| **Windows PowerShell 5.1 與沙箱邊界** | 部分指令預設 Unix shell 或 `rg`、WSL2 政策示例 | 明確納入 Antigravity Windows PowerShell 5.1 語法規則、標準沙箱優先（`BypassSandbox: false`）與單步驟申請 `BypassSandbox: true` 原則，保留 `wsl-access-boundary` 的「嚴守平台明確拒絕、禁止改道繞過」核心精神；`code-intelligence` 補上未安裝 `rg` 時改用 PowerShell `Select-String` + `read_file` 的指引。 |

## 二、包含的 11 項 Antigravity Skills

全部位於 `plugins/bot-emperor/skills/`：

1. `agtf-core` — AGTF Core 責任契約、Antigravity Adapter 與 Session Startup POST v0.1.1（含 PowerShell 預檢腳本與 13 項回歸測試）
2. `bureau-bootstrap` — AI 組織與角色盤點（含 Node.js JSON 驗證器與範本）
3. `code-intelligence` — 授權程式庫定位、符號分析與版本／雜湊證據核對
4. `communication-grounding` — 最小充分共同認知對齊與正式寫入待確認閘門
5. `dispatch-management` — 多階段委派任務之行動閉環、回收、獨立驗收與阻塞處理
6. `explore-before-building` — 面對未知先求廣再求深與最小區分探針
7. `heterogeneous-agent-collaboration` — 異質子代理協作決策、Antigravity 原生派工指引與實驗性槓鈴配置
8. `knowledge-distillation` — 跨任務經驗檢索與持久沉澱（區分暫存 Artifact 與正式知識）
9. `pmbot-management` — 選用之單體 PmBot 管理／執行分離規範（Antigravity 子代理分層版）
10. `problem-management` — 卡關與阻塞恢復 v0.3.0（含擴展方法參考與候選性質定義）
11. `resource-aware-dispatch` — 確定性工具優先、資源／模型／路由／計量分離記錄

## 三、本機套用與驗證

### 1. 執行靜態規格與完整度驗證

```powershell
.\scripts\verify-antigravity-spec.ps1
```

### 2. 套用至本機 Antigravity 全域 Plugin 目錄

```powershell
# 先乾跑預覽
.\scripts\install-antigravity.ps1 -DryRun

# 正式安裝 bot-emperor 至 %USERPROFILE%\.gemini\config\plugins\bot-emperor
.\scripts\install-antigravity.ps1

# 若本機已登入 OpenAI Codex CLI，可同時安裝選用伴隨 Plugin codex-bridge（跨供應商 AGTF 路由）
.\scripts\install-antigravity.ps1 -IncludeCodexBridge
```

安裝完成後，可於 Antigravity UI 的 **Customizations / Plugins** 管理 `bot-emperor`（隨時可停用或移除，不改動 `config.json`）。

### 3. 回退方式

- **停用／移除本機安裝**：在 Antigravity Plugins 頁面停用或刪除 `%USERPROFILE%\.gemini\config\plugins\bot-emperor`。
- **分支回退**：本分支對 `main` 為純增量提交，不修改任何既有 Codex 檔案；如需撤回可單純 revert 提交或移除 `antigrivitySkills` 分支。

## 四、證據與驗證邊界（誠實揭露）

- 本分支已完成靜態規格驗證（JSON 格式、`rules/AGENTS.md` 位元組上限、11 項 Skill frontmatter 與目錄名核對、相對連結檢查、`GOVERNANCE.md` SHA-256 核對，以及 `agtf-core` 13 項 POST 測試）。
- 靜態檢查**不代表**已完成新 Session 實時行為驗收、跨模型派工效益驗證或平台自動強制證明；這些執行時性質在另行實測前均保持 `unknown` / 未驗證狀態。
