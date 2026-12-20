# 有限域契约验证

- 实现提交 `a6fa36905d1ea0f606cbd49110702bef1bcb1382`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为嵌入式硬件抽象（HAL）引脚描述器，校验端口编号、引脚索引、工作模式与复用功能（AF0..AF15）合法性。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 14 个，为假的有 18 个。
- 输入边界为端口 0..3、引脚 0..16、模式 0..3 与复用功能 0..16 共 48 组引脚配置校验。
- 契约文件 SHA-256 为 `29d6b7e175f24331391ceee5bc82d129391722235f30a39b0f56f8aeef3757b2`。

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

在临时副本把 `    if mode == 2 && (alt_fn < 0 || alt_fn > 15) {` 改为 `    if mode == 2 && alt_fn < 0 {` 后，第 11 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
