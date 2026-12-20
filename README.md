# k-error-report

K0063 · 诊断报告 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

将非空错误文本、数字码与来源格式化为独立 JSON 报告。

## 架构与安装

公开接口与实现位于 [`error_report.k`](error_report.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import error_report;`：

```sh
k add kense-labs/k-error-report --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](error_report.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：消息长度 0..15，两种来源名，验证空消息不写入。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
