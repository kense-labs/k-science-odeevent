# k-science-odeevent

K1633 · 积分事件定位 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

积分轨迹零交叉事件定位器，按方向过滤上升/下降穿越并用线性插值定位精确穿越时刻。

## 架构与安装

根门面 [`science_odeevent.k`](science_odeevent.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import science_odeevent;`：

```sh
k add kense-labs/k-science-odeevent --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](science_odeevent.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：方向模式 -1..1、目标阈值与轨迹点组合共 36 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
