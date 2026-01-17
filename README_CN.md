# Isaac Lab + GR00T 部署指南

[🇺🇸 English](README.md) | [🇨🇳 中文说明](README_CN.md)

> 从零开始在阿里云部署具身智能开发环境的完整教程
> 
> ✅ **已验证可复现**（2026年1月）
> 
> 实测环境：阿里云 A10 GPU 抢占式实例

## 概述

本仓库提供在云端 GPU 实例上部署 NVIDIA Isaac Lab 和 GR00T 的**完整可复现教程**。

从基础环境配置到运行 GR00T 模型控制 G1 机器人，每一步都经过实际验证。

### 架构

```
宿主机 (Ubuntu 22.04 + A10 GPU)
├── Docker: isaac-sim-gui
│   ├── Isaac Sim 4.2.0
│   ├── Isaac Lab v1.4.1
│   └── VNC显示 (端口6080)
└── Conda: groot环境
    ├── Isaac-GR00T代码
    ├── GR00T-N1.6-3B模型 (通用)
    └── GR00T-N1.6-G1-PnPAppleToPlate模型 (G1专用)
```

### 特点

- ✅ **完全可复现**：每一步都经过实际验证
- 📝 **详细说明**：包含所有可能遇到的问题和解决方案
- 💰 **成本透明**：约 30 元人民币完成整个教程
- 🚀 **快速部署**：按步骤执行，2-3 小时完成部署
- 🔧 **踩坑记录**：记录了所有常见错误和解决方法

### 费用

- **实测成本**：约 30 元人民币（抢占式实例 + 流量费）
- **账户要求**：阿里云账户需充值 100 元以上才能购买抢占式实例
- 实际费用可能因实例价格和使用时长有所差异

## 文档

- 📖 [中文教程](docs/tutorial_cn.md) - **完整详细教程**
- [English Tutorial](docs/tutorial_en.md) (Coming soon)

## 快速开始

### 前置要求

1. 阿里云账户（充值 100 元以上）
2. 注册 [NVIDIA NGC 账户](https://ngc.nvidia.com)（免费）
3. 基础 Linux 命令行知识

### 部署流程

```bash
# 1. 创建阿里云 A10 GPU 实例（Ubuntu 22.04）
# 2. 按照教程依次执行：

基础环境配置 → VNC 远程桌面 → Isaac Sim + Isaac Lab → GR00T 环境 → MuJoCo 评估
```

详细步骤请查看 [完整教程](docs/tutorial_cn.md)。

### 验证结果

完成教程后，你将能够：

- ✅ 在 VNC 远程桌面中运行 Isaac Lab 仿真
- ✅ 使用 GR00T 模型进行推理
- ✅ 在 MuJoCo 中观看 G1 机器人执行"抓苹果放盘子"任务

## 硬件要求

- **GPU**: NVIDIA A10 24GB 或更高（RTX 3090/4090 也可）
- **内存**: 32GB+（推荐 58GB+）
- **硬盘**: 150GB+ SSD
- **网络**: 稳定的互联网连接（需下载约 50GB 数据）

## 软件版本

本教程基于以下版本组合验证：

- Ubuntu 22.04
- CUDA 12.2 + Driver 535
- Docker 29.1.5 + NVIDIA Container Toolkit 1.17.4
- Isaac Sim 4.2.0 + Isaac Lab v1.4.1
- PyTorch 2.5.1 + CUDA 12.1
- GR00T N1.6 + transformers 4.51.3

⚠️ **版本重要性**：强烈建议使用相同版本，其他版本组合可能需要自行调整。

## 常见问题

教程中包含了详细的[常见问题与踩坑记录](docs/tutorial_cn.md#8-常见问题与踩坑记录)，涵盖：

- flash-attn 编译问题
- Docker 网络配置
- VNC 连接问题
- 模型下载失败
- Git LFS 文件问题
- 等等...

## 贡献

欢迎提交 Issue 和 Pull Request！

如果你在使用过程中遇到问题或有改进建议，请创建 Issue 并提供详细信息。

## 许可证

MIT

## 参考链接

- [Isaac Sim 官方文档](https://docs.omniverse.nvidia.com/isaacsim/latest/)
- [Isaac Lab GitHub](https://github.com/isaac-sim/IsaacLab)
- [Isaac-GR00T GitHub](https://github.com/NVIDIA-Omniverse/Isaac-GR00T)
- [GR00T 模型 HuggingFace](https://huggingface.co/nvidia/GR00T-N1.6-3B)
