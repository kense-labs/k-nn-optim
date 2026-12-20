# k-nn-optim

K1705 · 参数更新器 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

带权重衰减的动量 SGD / AdamW 神经网络参数更新器，校验学习率、动量系数与张量长度一致性。

## 架构与安装

根门面 [`nn_optim.k`](nn_optim.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import nn_optim;`：

```sh
k add kense-labs/k-nn-optim --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](nn_optim.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：参数长度、学习率与动量超参数共 24 组状态，验证正梯度使权重严格下降。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
