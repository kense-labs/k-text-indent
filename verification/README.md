# 有限域契约验证

- 实现提交 `972ddd63a01ab0a5853731d8a43f437246500b0d`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为逐行返回行起点、正文起止字节、缩进列数及空格和制表符是否混用，制表位宽 1–256，支持 CR、LF、CRLF。空输入表示一个空行。先校验 UTF-8，失败不追加。未将其他 Unicode 空白作为缩进。
- [独立判据及枚举](model.k) 生成 400 个观察值，期望为真的有 180 个，为假的有 220 个。
- 输入边界为8 个制表位宽、0–9 个前导空格及 5 种正文，独立累加寻找下一制表位，核对正文范围、混合缩进、错误起点和未追加。端到端增加多行、不同换行、空行与失败后重放。
- 契约文件 SHA-256 为 `c9d106cce96849a0170be17f8299921ba90c7e1460d0da0be2290c3e7b3eab99`。

## 结果

```text
states: 799 generated, 400 distinct, 0 left on queue, depth 2
actions (times enabled): Done=399 Evaluate=399
VERDICT: PASS
states: 801 generated, 401 distinct, 0 left on queue, depth 2
actions (times enabled): Done=400 Evaluate=400
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `tab > 256` 改为 `tab >= 256` 后，第 300 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
