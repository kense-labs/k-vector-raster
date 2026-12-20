# 有限域契约验证

- 实现提交 `0f1da2d67e757c2525e9eb1d659bddf98d1e03b4`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 软件三角形光栅化器，基于有向边缘函数判定像素中心覆盖并统计覆盖像素数，拒绝退化共线三角形。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 4 个，为假的有 8 个。
- 输入边界为画布尺寸、三角形顶点(共线/非退化)共 24 组光栅化验证。
- 契约文件 SHA-256 为 `90dd781e832b9a3d6d372a00456a30a0095a7a94a6559922f306f80c87f70944`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if area2 == 0 {` 改为 `    if area2 < 0 {` 后，第 6 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
