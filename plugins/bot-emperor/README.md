# Bot-Emperor Governance & Skills (Antigravity Plugin)

本 Plugin 將 [`JonesLai25/Bot-Emperor`](https://github.com/JonesLai25/Bot-Emperor) 的工程憲章（P01–P23）、組織治理原則（G01–G16）與 11 項實務 Skills，從 Codex 規格改寫為本機 **Antigravity 原生 Plugin 規格**。

## 套件結構

```text
plugins/bot-emperor/
├── plugin.json                     # Antigravity Plugin 清單
├── hooks.json                      # SessionStart 自動完整性預檢 Hook（DEGRADED/BLOCKED，絕不放行 READY）
├── hooks/
│   └── session-start-preflight.ps1 # 核對 rules/AGENTS.md、GOVERNANCE.md 與 agtf-core/MANIFEST.sha256
├── README.md                       # 本說明檔（供人閱讀）
├── rules/
│   └── AGENTS.md                   # 常駐中文憲章索引與 AGTF Core 核心責任契約（嚴格 < 24 KB，無 frontmatter）
├── agents/                         # Antigravity 原生靜態 SubAgent 角色定義
│   ├── agtf-executor.md            # 執行者（read/edit/write/run_command/manage_task/search_web）
│   ├── agtf-advisor.md             # 唯讀顧問（read_file/search_web）
│   └── agtf-reviewer.md            # 獨立驗收者（read_file/run_command/manage_task，無寫檔工具）
├── references/
│   ├── GOVERNANCE.md               # 正式治理基準全文（離線按需 read_file）
│   ├── core-service-goal-calibration-r3.md      # G01 候選補充 r3
│   └── resource-route-cost-principle-v0.1.1.md  # 資源路由與成本歸屬候選補充 v0.1.1
└── skills/                         # 單層掃描；資料夾名與 SKILL.md frontmatter name 完全一致
    ├── agtf-core/                  # 整合 AGTF Core + Session Startup POST v0.1.1 + Antigravity Adapter
    ├── bureau-bootstrap/
    ├── code-intelligence/
    ├── communication-grounding/
    ├── dispatch-management/
    ├── explore-before-building/
    ├── heterogeneous-agent-collaboration/
    ├── knowledge-distillation/
    ├── pmbot-management/
    ├── problem-management/
    └── resource-aware-dispatch/
```

## 安裝方式

- **全域安裝（本機所有工作區適用，推薦）**：於儲存庫根目錄執行：
  ```powershell
  .\scripts\install-antigravity.ps1
  ```
  或手動將 `plugins/bot-emperor` 複製到 `%USERPROFILE%\.gemini\config\plugins\bot-emperor`。安裝後可於 Antigravity **Customizations / Plugins** 單鍵啟用、停用或移除。
- **工作區套用**：本分支已附 `.agents/plugins.json`，在 Antigravity 開啟此儲存庫即可依工作區發現機制掃描 `plugins/bot-emperor`。

## 驗證範圍與限制

- 可執行 `.\scripts\verify-antigravity-spec.ps1` 檢查 JSON、24 KB 規則上限、Skill frontmatter 與目錄名稱一致性、相對連結、治理基準 SHA-256 及 AGTF POST 回歸測試。
- 靜態檢查通過僅證明檔案格式與完整性，**不證明**新 Session 自動發現、實時行為遵從或成本節省；請於實際工作區另行觀察確認。
