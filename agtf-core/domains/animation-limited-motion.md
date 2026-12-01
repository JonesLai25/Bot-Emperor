# Animation DCF：分鏡到有限動態 IR

狀態：`candidate` · 版本：`0.1.0`。版權：JonesLai25（AGTF 研究持有人），2026；依儲存庫根目錄 [`LICENSE`](../../LICENSE) 採 CC BY 4.0 授權。本文件為持有人研究草案的重整改寫；來源草稿及素材未隨包提供。
適用：一個已核准單鏡頭，從靜態畫面產生有限動畫的製作規格。未驗證生成、拆圖、渲染或藝術效果。

## Capability

- ID：`animation.limited-motion-from-approved-layout`
- 輸入：核准 layout/still（hash）、角色/場景參照、導演/故事意圖、對白/音軌（若有）、連續性限制、目標時長與 fps。
- 目標：保持核准構圖與人物辨識，選最少且足夠的動態，輸出 Production IR 供工廠協商。
- 不適用：要求改劇情/美術、缺少核准靜態基底、需要大幅新視角或完整角色動作但無補圖/新原畫能力。

## Practice

1. 先確認固定畫面與意圖。不要因「要動畫」就預先拆層。
2. 選擇最小工法：保持靜態、整圖運鏡、嘴/眼/眉差分、局部變形或分層視差；只在必要時補圖。較複雜的技法須列出素材依賴和遮擋風險。
3. 明確時間基準與每層曝光/動作區間。對白以音訊軸為準，檢查說話者、停頓和閉口；相鄰鏡頭保留視線、道具、方向、光向等連續性。
4. 將選擇寫成候選 Production IR；Render IR 留給實際工廠，不先假定工具或 GPU。

## 最小候選 payload

```yaml
shot_id: S01
approved_layout: {uri: approved/S01.png, sha256: required}
duration_frames: 144
fps: {numerator: 24, denominator: 1}
performance: {body: hold, eyes: natural_blink, mouth: audio_driven}
camera: {mode: fixed}
layers: [mouth_variants, eye_variants]
constraints: [preserve_character_identity, preserve_story_intent, preserve_composition]
acceptance: [no_unintended_occlusion, dialogue_and_speaker_match]
required_evidence: [preview, asset_manifest, independent_review]
```

示例值是試驗假設，不代表對話來源素材存在或格式已定稿。

## 可觀察品質條件與反例

| 條件 | 方法/證據 | 反例（拒絕/退修） |
|---|---|---|
| 核准構圖及角色識別保留 | 比較核准 layout 與預覽首/中/尾影格；記錄裁切及區域差異 | 鏡頭裁切必要表情、角色比例/衣著無意變化 |
| 聲音與說話者對應 | 對照音軌時間標記及 mouth variants；獨立聽看 review | 非說話者口型活動、停頓中口型未閉 |
| 活動區域無缺口/遮擋錯誤 | 檢查運動包絡與關鍵影格 | 手臂越過桌面卻被桌面遮住，移動後露出未補區域 |
| 連續性保持 | 與相鄰 cut 的核准狀態逐項比對 | 道具持有人/視線/移動方向無意跳變 |
| 必要審美/敘事意圖成立 | 獨立審片依原 brief 做 pass/fail/unknown，附時間點和理由 | 只有技術檢查通過就聲稱情緒演出有效 |

所有 Recipe 仍是候選；無預覽和獨立 review 時 maturity 不升級。實際 fps、時長及差分需按案件核准，並非固定標準。
