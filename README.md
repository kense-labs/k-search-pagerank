# k-search-pagerank

K0717 · 链接重要度 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

整数定标 PageRank 幂迭代计算器(阻尼系数 d=80%)，执行指定迭代轮次并选出最高权节点，校验节点数与迭代参数。

## 架构与安装

根门面 [`search_pagerank.k`](search_pagerank.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import search_pagerank;`：

```sh
k add kense-labs/k-search-pagerank --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](search_pagerank.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：节点数 0..3、迭代轮次 0..3 与有向边拓扑组合共 36 组 PageRank 计算。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
