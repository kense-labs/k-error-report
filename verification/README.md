# 有限域契约验证

- 实现提交 `2ac48f6cecff56e25594d9d637fe5d51ac931c99`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为将非空错误文本、数字码与来源格式化为独立 JSON 报告。
- [独立判据及枚举](model.k) 生成 34 个观察值，期望为真的有 32 个，为假的有 2 个。
- 输入边界为消息长度 0..15，两种来源名，验证空消息不写入。
- 契约文件 SHA-256 为 `c6e1e8d99498a5dcbb96b95ccd473546ad9acb11f1968a251c9f496f8b5cfcf5`。

## 结果

```text
states: 67 generated, 34 distinct, 0 left on queue, depth 2
actions (times enabled): Done=33 Evaluate=33
VERDICT: PASS
states: 69 generated, 35 distinct, 0 left on queue, depth 2
actions (times enabled): Done=34 Evaluate=34
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `inline fn render_report(code: i64, message: const u8[:], source: const u8[:], out: u8[>..]&) -> bool {
    if message.len == 0 { return false; }` 改为 `inline fn render_report(code: i64, message: const u8[:], source: const u8[:], out: u8[>..]&) -> bool {
    if message.len == 1 { return false; }` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
