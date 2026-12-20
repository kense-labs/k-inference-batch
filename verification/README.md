# 有限域契约验证

- 实现提交 `15ce3fb122b3fcb0bf2eebd23f69fb9bd3fbba65`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为连续动态批处理（Continuous Batching）入队调度器，强制单批请求数与总令牌预算双重上限。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 22 个，为假的有 14 个。
- 输入边界为当前批内请求数、已占令牌数与新请求令牌数共 24 组状态，绝不超预算入队。
- 契约文件 SHA-256 为 `4191d343c9741ae83b914887e9a68e88d6400ad28df7574e8150c53e17731baa`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if q.active_reqs >= q.max_reqs || q.active_tokens + req_tokens > q.max_tokens {` 改为 `    if q.active_reqs >= q.max_reqs || q.active_tokens + req_tokens >= q.max_tokens {` 后，第 8 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
