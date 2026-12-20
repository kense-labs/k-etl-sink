# k-etl-sink

K0743 · 输出连接器 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

幂等 ETL 输出连接器，按检查点序号去重重放批次，仅提交 checkpoint+1 的新批次，跳号失败保留最后确认位置。

## 架构与安装

根门面 [`etl_sink.k`](etl_sink.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import etl_sink;`：

```sh
k add kense-labs/k-etl-sink --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](etl_sink.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：当前检查点 0..2、来批编号 0..4 与批次行数 0..2 共 45 组写入与重放。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
