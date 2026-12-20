# k-text-indent

K0031 · 缩进分析 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

逐行返回行起点、正文起止字节、缩进列数及空格和制表符是否混用，制表位宽 1–256，支持 CR、LF、CRLF。空输入表示一个空行。先校验 UTF-8，失败不追加。未将其他 Unicode 空白作为缩进。

## 架构与安装

根门面 [`text_indent.k`](text_indent.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import text_indent;`：

```sh
k add kense-labs/k-text-indent --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](text_indent.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：8 个制表位宽、0–9 个前导空格及 5 种正文，独立累加寻找下一制表位，核对正文范围、混合缩进、错误起点和未追加。端到端增加多行、不同换行、空行与失败后重放。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
