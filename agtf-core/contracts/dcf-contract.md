# DCF 能力描述契約

狀態：`candidate` · 版本：`0.1.0`。版權：JonesLai25（AGTF 研究持有人），2026；依儲存庫根目錄 [`LICENSE`](../../LICENSE) 採 CC BY 4.0 授權。本文件為持有人研究草案的重整改寫，原始來源文件未隨包提供。
適用：一項可按需載入、可替換、可單獨驗收的能力描述。不是 JSON/YAML Schema，也不要求每項都另建服務或資料夾。

## 最少欄位

```yaml
id: domain.capability-name
version: 0.1.0
maturity: candidate # candidate | validated | adopted | deprecated | rejected
capability: "能力、目的與邊界"
applicability: ["觸發條件", "不適用條件"]
knowledge:
  sources: ["本研究包內的相對路徑或外部來源 URL"]
practice:
  steps: ["必要技法或判斷規則"]
  alternatives: ["較簡單或可行替代"]
contract:
  inputs: ["引用與必要素材"]
  outputs: ["預期成果"]
  dependencies: ["確切依賴或空清單"]
quality:
  required: ["可觀察的必要條件"]
  stop: ["停止或升級條件"]
evidence:
  refs: ["已取得的證據引用；未取得時為空"]
  status: not_run
```

## 語意

- `candidate` 只代表描述或配方可供小範圍試驗，不代表已有效。
- 升為 `validated` 至少要有可重現案例、來源、獨立驗收結果、適用範圍和反例；`adopted` 還需要實際使用的適用證據。
- 依賴缺失、版本不相容、素材不足或能力未提供時，明確拒絕/協商；不得默默略過或降級必要品質。
- 來源可指向 `sources/` 的快照；只引用而未讀取的外部材料須標為待查，不得轉述為已核實。
- 四種資產保持差異：Skill 是入口，Recipe 是候選工法組合，Tool 是執行機制，IR 是交換契約。
