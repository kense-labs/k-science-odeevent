# 积分事件定位接口草案

建议导入名为 `science_odeevent`。以下为讨论用伪签名，未承诺 K ABI。

```text
detect_crossing(input, options) -> Result
odeevent_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 函数采样和容差，首个夹具使用「为积分事件定位构造最小有效函数采样和容差，调用 detect_crossing。对照组覆盖常数、多项式与已知解析解」 |
| 成功 | 返回近似值及误差估计，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。超迭代上限报告未收敛 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
