# k-dsp-envelope

K1574 · 振幅包络 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K ADSR 振幅包络发生器，按起音(Attack)/衰减(Decay)/延音(Sustain)时间窗分段线性求值并钳位于 [0,1000]。

## 架构与安装

根门面 [`dsp_envelope.k`](dsp_envelope.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import dsp_envelope;`：

```sh
k add kense-labs/k-dsp-envelope --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](dsp_envelope.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：采样时刻(-1..300)、起音/衰减时长与延音电平共 24 组包络验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
