# Solana 四项目源码归档

本仓库按项目和版本保存 9 份源码快照。点击版本进入对应目录，点击提交号查看上游版本。各快照独立存放，保留项目内的原始路径。共 11,806 个文件条目，包含源码、测试、配置、文档、资源及符号链接，另有 6 个子模块指针。

| 项目 | 本仓库中的版本 | 上游提交 |
| --- | --- | --- |
| Agave | [master](01-Agave/source/) | [3e2d2a39](https://github.com/anza-xyz/agave/tree/3e2d2a39374b71f33cffdc3f4217edda50b5e43a) |
| Agave | [v4.5.2](01-Agave/source-stable-v4.5.2/) | [cc3309b5](https://github.com/anza-xyz/agave/tree/cc3309b573fc46ea7e5beece3bcfb2b455cf3599) |
| Agave | [v5.0.0-beta.0](01-Agave/source-beta-v5.0.0-beta.0/) | [d6d7e8d8](https://github.com/anza-xyz/agave/tree/d6d7e8d861529692915afa6b4d6fecbdd6cbeded) |
| Firedancer | [v26.12.2](02-Firedancer/source/) | [afdbf90c](https://github.com/firedancer-io/firedancer/tree/afdbf90cb074df301550fed6f7a5c9d543d8d76c) |
| SPL Stake Pool | [主网发布版 program@v2.2.0](03-Stake-Pool/source-deployed/program/src/) | [600c4a92](https://github.com/solana-program/stake-pool/tree/600c4a92286a7ec06404cc03172c10269068396a) |
| SPL Stake Pool | [main](03-Stake-Pool/source-main-8e76c242/program/src/) | [8e76c242](https://github.com/solana-program/stake-pool/tree/8e76c242cf0b25a2d9416ba124b9c88ced883d76) |
| SPL Stake Pool | [此前的 main](03-Stake-Pool/source-main/program/src/) | [4f67a84d](https://github.com/solana-program/stake-pool/tree/4f67a84deb93d00a1fc9f1dd8f8788c193d5711b) |
| Anchor | [1.0.2 · 缓存的 origin/master](04-Anchor/source-origin-master-94df365f/) | [94df365f](https://github.com/otter-sec/anchor/tree/94df365f8442a3acb6403ba4348d1b5b0a90f3ed) |
| Anchor | [1.0.2 · 本地 master](04-Anchor/source/) | [00e9d882](https://github.com/otter-sec/anchor/tree/00e9d882f88759e46d79a34f9dfa6cc88f7ca78a) |

## 归档范围

- **Agave** 的稳定版和 beta 版已覆盖本地 229 个发行包的实现源码，未重复存放压缩包。
- **Firedancer** 按发布标签保存源码和随附的测试、配置及第三方许可。参见 [LICENSE](02-Firedancer/source/LICENSE) 和 [NOTICE](02-Firedancer/source/NOTICE)。
- **SPL Stake Pool** 的三个版本各收录 8 份程序实现、29 份 Rust 测试及配套文件。保留原始工作区清单和 Makefile。本地归档不含清单引用的 `clients/cli` 以及两个外部测试二进制文件。构建完整工作区请使用上表对应的上游提交。
- **Anchor** 的两份快照均保留三个测试子模块的固定提交。子模块代码未在本地展开，详见各版本的 `.gitmodules`。

版本名以归档时的提交为准。各项目及其依赖沿用对应版本内的许可和版权声明。

## 版本核对

以下为各目录的 Git 树对象 ID。Agave、Firedancer 和 Anchor 可直接与上游对应提交的根目录核对。Stake Pool 的 ID 仅对应本仓库收录的程序和配套文件。

| 目录 | 文件条目 | Git 树对象 ID |
| --- | ---: | --- |
| [01-Agave/source](01-Agave/source/) | 1821 | `b40c137579ce182dde57fa646fa90ed9f675ce1b` |
| [01-Agave/source-stable-v4.5.2](01-Agave/source-stable-v4.5.2/) | 1881 | `f71b0b4d74896e8f5f31daa488cf1d3c0959b160` |
| [01-Agave/source-beta-v5.0.0-beta.0](01-Agave/source-beta-v5.0.0-beta.0/) | 1814 | `b63554e42a92694057ce55a63c18af8415c87cba` |
| [02-Firedancer/source](02-Firedancer/source/) | 3408 | `f3b1c3c99370b2563f1c27b25aca56fd5dbee356` |
| [03-Stake-Pool/source-deployed](03-Stake-Pool/source-deployed/) | 46 | `6303b398ef4b7e8dc3708f71909df318e09e11f0` |
| [03-Stake-Pool/source-main-8e76c242](03-Stake-Pool/source-main-8e76c242/) | 46 | `2f7651e6e7a2888c7a29f302c313815e359df830` |
| [03-Stake-Pool/source-main](03-Stake-Pool/source-main/) | 46 | `a8a550d8852f7dfc02defccebb453855c119824f` |
| [04-Anchor/source-origin-master-94df365f](04-Anchor/source-origin-master-94df365f/) | 1397 | `959f6ac179ce8049a433db2f2fdca6ea8e0e23e6` |
| [04-Anchor/source](04-Anchor/source/) | 1347 | `f6f1a72be1fac561c00483b8883cbbc22b82113a` |
