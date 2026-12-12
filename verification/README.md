# 有限域契约验证

- 实现提交 `6e653051296d8fda9a7afef27b1d93ca3d1ba8c2`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为将非空错误文本、数字码与来源格式化为独立 JSON 报告。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 30 个，为假的有 2 个。
- 输入边界为消息长度 0..15，两种来源名，验证空消息不写入。
- 契约文件 SHA-256 为 `4114c2356840d616df22287b54624e8d4821d5ab399ce0f64c3131f4942806f0`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if message.len == 0 { return false; } format(out, "{\"code\":", code, ",\"message\":"); json::format_string(out, message); out.append(",\"source\":"); json::format_string(out, source); out.push('}'); return true;` 改为 `    if message.len == 1 { return false; } format(out, "{\"code\":", code, ",\"message\":"); json::format_string(out, message); out.append(",\"source\":"); json::format_string(out, source); out.push('}'); return true;` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
