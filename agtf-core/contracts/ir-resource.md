# 最小 IR 與 Resource Contract

狀態：`candidate` · 版本：`0.1.0`。版權：JonesLai25（AGTF 研究持有人），2026；依儲存庫根目錄 [`LICENSE`](../../LICENSE) 採 CC BY 4.0 授權。本文件為持有人研究草案的重整改寫，原始來源文件未隨包提供。
適用：將要求、候選專業 payload、執行回報、預覽/程式差異和獨立 review 串起來。欄位為示意，不是已發布 Schema。

## Request IR

```yaml
schema_version: "0.1"
case_id: required
task_id: required
revision: positive_integer
domain: animation | code
input_refs:
  - uri: required
    sha256: required_for_fixed_input
output_contract: required
constraints: []
acceptance:
  - id: required
    criterion: observable
    method: required
    required: true
required_evidence: []
budget:
  max_attempts: 2
payload_ref: required
```

輸入參照必須可解析並固定版本；跨信任界線使用內容 hash 或等效完整性證據。未知必填欄位或不支援語意要拒絕/協商，不能靜默忽略。領域 payload 可以不同；最小外殼維持目標、依賴、限制、驗收、預算和證據。

## 結果與 Review

執行結果至少記錄 `case_id`, `task_id`, `revision`, `status`, `output_refs`, `capability_version`, `evidence_refs`, `limitations`。狀態限 `SUCCEEDED`, `FAILED`, `UNSUPPORTED`, `TIMEOUT`, `UNKNOWN`；`SUCCEEDED` 只准進入驗收，不等於接受。

Review 每項條件記 `pass|fail|unknown`、reviewer、被驗收輸出 hash、觀察方法、缺陷位置及局部修正需求。必要條件 `unknown` 不可接受。動畫缺陷用 shot/frame range；程式缺陷用檔案與行/輸入案例。

## Resource Capability / Job

能力查詢回覆：能力及版本、支援輸入/輸出、品質限制、依賴、預估成本/時間（若可得）。提交前取得明確授權與 `request_id`；服務若支援冪等，使用同一識別重試。只提供能力需要的最少資料。

提交回覆只表示協定已回覆。管理者按查詢介面確認實際狀態；`UNSUPPORTED` 協商替代，`FAILED` 保留診斷，`TIMEOUT/UNKNOWN` 先查既有工作狀態，不盲目重送。沒有可查詢狀態時，標示此限制，不宣稱 exactly-once 或自動恢復。mock 回覆須顯示 `evidence_kind: mock`，不可作真實生產能力證明。
