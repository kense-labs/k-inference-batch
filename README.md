# k-inference-batch

K1733 · 动态批处理 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

连续动态批处理（Continuous Batching）入队调度器，强制单批请求数与总令牌预算双重上限。

## 架构与安装

根门面 [`inference_batch.k`](inference_batch.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import inference_batch;`：

```sh
k add kense-labs/k-inference-batch --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](inference_batch.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：当前批内请求数、已占令牌数与新请求令牌数共 24 组状态，绝不超预算入队。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
