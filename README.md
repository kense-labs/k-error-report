# k-error-report

K 语言的诊断报告库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

将非空错误文本、数字码与来源格式化为独立 JSON 报告。

## 使用

```k
import error_report from "kense-labs/k-error-report@main";
```

[实际接口](error_report.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为消息长度 0..15，两种来源名，验证空消息不写入。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
