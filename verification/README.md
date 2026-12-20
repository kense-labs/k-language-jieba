# 有限域契约验证

- 实现提交 `d5b4c10a0db489ed61b63a9e307ba2b197ad63a1`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为正向最大匹配中文词典切分器，支持中英混合与未知字符原位保留，校验词长上限并保证总字节无损覆盖。
- [独立判据及枚举](model.k) 生成 15 个观察值，期望为真的有 9 个，为假的有 6 个。
- 输入边界为最大词长配置、中英混合与空串输入共 24 组状态。
- 契约文件 SHA-256 为 `39d344dd495013baecb15295527584b9a1af1208883cb062eccdb331fc11982d`。

## 结果

```text
states: 29 generated, 15 distinct, 0 left on queue, depth 2
actions (times enabled): Done=14 Evaluate=14
VERDICT: PASS
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if max_word_bytes < 3 || max_word_bytes > 24 {` 改为 `    if max_word_bytes < 3 || max_word_bytes >= 24 {` 后，第 9 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
