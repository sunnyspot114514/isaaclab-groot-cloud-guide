# Isaac Lab + GR00T Deployment Guide

[🇺🇸 English](README.md) | [🇨🇳 中文说明](README_CN.md)

> Complete guide for deploying embodied AI development environment from scratch
> 
> ✅ **Verified and Reproducible** (January 2026)
> 
> Tested on: Alibaba Cloud A10 GPU Spot Instance

## Overview

This repository provides a **complete and reproducible tutorial** for deploying NVIDIA Isaac Lab and GR00T on cloud GPU instances.

From basic environment setup to running GR00T models controlling G1 robots, every step has been verified.

### Architecture

```
Host (Ubuntu 22.04 + A10 GPU)
├── Docker: isaac-sim-gui
│   ├── Isaac Sim 4.2.0
│   ├── Isaac Lab v1.4.1
│   └── VNC Display (port 6080)
└── Conda: groot environment
    ├── Isaac-GR00T code
    ├── GR00T-N1.6-3B model (general)
    └── GR00T-N1.6-G1-PnPAppleToPlate model (G1 specific)
```

### Features

- ✅ **Fully Reproducible**: Every step verified in practice
- 📝 **Detailed Instructions**: Includes all potential issues and solutions
- 💰 **Cost Transparent**: ~$4 USD to complete the entire tutorial
- 🚀 **Quick Deploy**: 2-3 hours following the steps
- 🔧 **Troubleshooting**: Documents all common errors and fixes

### Cost

- **Estimated cost**: ~$4 USD (using spot instances + traffic)
- **Account requirement**: Alibaba Cloud account with sufficient balance
- Actual cost may vary based on instance pricing and usage time

## Documentation

- 📖 [中文教程](docs/tutorial_cn.md) - **Complete Detailed Tutorial**
- [English Tutorial](docs/tutorial_en.md) (Coming soon)

## Quick Start

### Prerequisites

1. Alibaba Cloud account (with sufficient balance)
2. Register [NVIDIA NGC account](https://ngc.nvidia.com) (free)
3. Basic Linux command line knowledge

### Deployment Flow

```bash
# 1. Create Alibaba Cloud A10 GPU instance (Ubuntu 22.04)
# 2. Follow the tutorial step by step:

Basic Setup → VNC Desktop → Isaac Sim + Isaac Lab → GR00T Environment → MuJoCo Evaluation
```

See the [complete tutorial](docs/tutorial_cn.md) for detailed steps.

### Expected Results

After completing the tutorial, you will be able to:

- ✅ Run Isaac Lab simulations in VNC remote desktop
- ✅ Perform inference with GR00T models
- ✅ Watch G1 robot execute "pick apple and place on plate" task in MuJoCo

## Requirements

- **GPU**: NVIDIA A10 24GB or higher (RTX 3090/4090 also works)
- **RAM**: 32GB+ (58GB+ recommended)
- **Storage**: 150GB+ SSD
- **Network**: Stable internet connection (need to download ~50GB data)

## Software Versions

This tutorial is verified with the following version combination:

- Ubuntu 22.04
- CUDA 12.2 + Driver 535
- Docker 29.1.5 + NVIDIA Container Toolkit 1.17.4
- Isaac Sim 4.2.0 + Isaac Lab v1.4.1
- PyTorch 2.5.1 + CUDA 12.1
- GR00T N1.6 + transformers 4.51.3

⚠️ **Version Importance**: Strongly recommend using the same versions. Other combinations may require adjustments.

## Common Issues

The tutorial includes detailed [troubleshooting section](docs/tutorial_cn.md#8-常见问题与踩坑记录) covering:

- flash-attn compilation issues
- Docker network configuration
- VNC connection problems
- Model download failures
- Git LFS file issues
- And more...

## Contributing

Issues and Pull Requests are welcome!

If you encounter problems or have suggestions, please create an Issue with detailed information.

## License

MIT

## References

- [Isaac Sim Documentation](https://docs.omniverse.nvidia.com/isaacsim/latest/)
- [Isaac Lab GitHub](https://github.com/isaac-sim/IsaacLab)
- [Isaac-GR00T GitHub](https://github.com/NVIDIA-Omniverse/Isaac-GR00T)
- [GR00T Models on HuggingFace](https://huggingface.co/nvidia/GR00T-N1.6-3B)
