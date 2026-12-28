# zh_text_guard

中文电商文案质检库（MoonBit）。上架前扫描标题/描述中的绝对化用语与承诺型表述，给出分级报告与评分，避免违规引流。

## API
- `check_text(text) -> Array[Finding]`
- `score(text) -> Int`（满分100）
- `report(text) -> String`
- `contains_word(text, word) -> Bool`

## 运行
```bash
moon check
moon test
```

MoonBit 线上开源黑客松参赛项目，真实场景：闲鱼店铺文案质检。
