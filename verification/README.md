# 有限域契约验证

- 实现提交 `7787d49b7eb60d98508a043c55b26678c0bf082c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为带权重衰减的动量 SGD / AdamW 神经网络参数更新器，校验学习率、动量系数与张量长度一致性。
- [独立判据及枚举](model.k) 生成 8 个观察值，期望为真的有 2 个，为假的有 6 个。
- 输入边界为参数长度、学习率与动量超参数共 24 组状态，验证正梯度使权重严格下降。
- 契约文件 SHA-256 为 `ba1ccea008a709fe2782230d1c28a0c030124d9195ad43de163a98c73f464895`。

## 结果

```text
states: 15 generated, 8 distinct, 0 left on queue, depth 2
actions (times enabled): Done=7 Evaluate=7
VERDICT: PASS
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if lr <= 0.0 || beta < 0.0 || beta >= 1.0 || decay < 0.0 {` 改为 `    if lr <= 0.0 || beta < 0.0 || beta > 1.0 || decay < 0.0 {` 后，第 7 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
