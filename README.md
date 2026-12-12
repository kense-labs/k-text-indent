# k-text-indent

K0031 · 缩进分析 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

逐行返回行起点、正文起止字节、缩进列数及空格和制表符是否混用，制表位宽 1–256，支持 CR、LF、CRLF。空输入表示一个空行。先校验 UTF-8，失败不追加。未将其他 Unicode 空白作为缩进。

## 使用与验证

在消费项目运行 `k add kense-labs/k-text-indent` 和 `k lock`，然后在源码中使用 `import text_indent;`。

[实现](text_indent.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

8 个制表位宽、0–9 个前导空格及 5 种正文，独立累加寻找下一制表位，核对正文范围、混合缩进、错误起点和未追加。端到端增加多行、不同换行、空行与失败后重放。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
