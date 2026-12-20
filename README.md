# k-editor-collab

K1278 · 多人文档同步 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

多人协同编辑操作转换（OT）位置重定位器，在远端插入先行到达时按确定性客户端 ID 决胜并平移本地插入偏移。

## 架构与安装

根门面 [`editor_collab.k`](editor_collab.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import editor_collab;`：

```sh
k add kense-labs/k-editor-collab --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](editor_collab.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：本地偏移、远端偏移、远端插入长度与客户端优先级共 48 组 OT 转换验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
