# Decen 项目源码归档

本地两套归档中有 13 个项目提供了实现源码。下表列出 8,045 个源码和脚本路径，同一文件随不同网络、版本或构建包出现时分别保留。另有一份 Adrena 调用接口源码。按文件内容去重后，共有 2,347 份不同源码及脚本。

| 项目 | 源码和脚本 | 主要内容 | 上游 |
|---|---:|---|---|
| [Frax](decen/Frax/) | 5,263 | 逐链地址源码包、官方仓库、发布版与编译依赖 | [FraxFinance](https://github.com/FraxFinance) |
| [Nosana](decen/Nosana/) | 546 | Jobs、Nodes、Pools、Rewards、Staking 与历史版本 | [nosana-ci/nosana-programs](https://github.com/nosana-ci/nosana-programs) |
| [SAEP](decen/SAEP/) | 422 | 链上程序、电路、服务、客户端与门户 | [SolanaAEP/saep](https://github.com/SolanaAEP/saep) |
| [Anchor](decen/Anchor/) | 372 | 语言框架、客户端、工具链与测试 | [otter-sec/anchor](https://github.com/otter-sec/anchor) |
| [UXD](decen/UXD/) | 347 | 稳定币程序和不同发布版本 | [UXDProtocol/uxd-program](https://github.com/UXDProtocol/uxd-program) |
| [SBC](decen/SBC/) | 289 | 代币、代付、支付服务与 [Tempo TIP-20](https://github.com/tempoxyz/tempo) | [stablecoinxyz](https://github.com/stablecoinxyz) |
| [Figure-Markets](decen/Figure-Markets/) | 221 | Provenance 与 Stellar 合约 | [figuremarkets](https://github.com/figuremarkets) |
| [Flipcash](decen/Flipcash/) | 186 | Reserve、完整定价表和历史快照 | [code-payments/flipcash-program](https://github.com/code-payments/flipcash-program) |
| [Squads](decen/Squads/) | 152 | V3、V4 和 Smart Account | [Squads-Protocol](https://github.com/Squads-Protocol) |
| [Wen](decen/Wen/) | 139 | Wen New Standard 与版税分配 | [wen-community/wen-program-library](https://github.com/wen-community/wen-program-library) |
| [Hastra](decen/Hastra/) | 70 | Vault Mint 与 Vault Stake | [provenance-io/hastra-sol-vault](https://github.com/provenance-io/hastra-sol-vault) |
| [Synthetify](decen/Synthetify/) | 30 | Exchange 与预言机类型 | [Synthetify/synthetify-protocol](https://github.com/Synthetify/synthetify-protocol) |
| [Stake-Pool](decen/Stake-Pool/) | 8 | SPL 质押池程序 | [solana-program/stake-pool](https://github.com/solana-program/stake-pool) |

## 版本与范围

同一项目有两组快照时，目录名 Hastra-Nosana 和 Solana-Mobile-Flipcash 表示其来源归档。历史版本、候选版本与测试网代码按原目录分开放置。归档中的代码可能与当前部署版本不同，部分工作区缺少独立构建需要的文件。

从编译输入中单独提取了 [Frax 的 44 份依赖](decen/Frax/compiler-inputs/) 和 [SBC 的 18 份依赖](decen/SBC/compiler-inputs/)。每组的 sources.json 记录原路径及 SHA-256。测试、接口、第三方依赖和脚本均按原文保留，许可证与署名沿用上游文件。

[Adrena](decen/interfaces/Adrena/) 仅有公开的 IDL 与 CPI 调用接口。[Solana Mobile](decen/interfaces/SKR/) 仅有 SKR Staking 历史接口，两个 SKR 程序都未取得原始实现。归档不包含反编译结果、链上二进制或本地复核日志。

## 文件校验

下载完整仓库后，在 decen 目录运行 `sha256sum -c SHA256SUMS`，可检查[文件清单](decen/SHA256SUMS)内的所有普通文件。请保留仓库中的相对符号链接。
