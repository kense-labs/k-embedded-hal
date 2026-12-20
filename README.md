# k-embedded-hal

K1141 · 硬件抽象约定 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

嵌入式硬件抽象（HAL）引脚描述器，校验端口编号、引脚索引、工作模式与复用功能（AF0..AF15）合法性。

## 架构与安装

根门面 [`embedded_hal.k`](embedded_hal.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import embedded_hal;`：

```sh
k add kense-labs/k-embedded-hal --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](embedded_hal.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：端口 0..3、引脚 0..16、模式 0..3 与复用功能 0..16 共 48 组引脚配置校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
