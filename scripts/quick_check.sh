#!/bin/bash
# 快速检查脚本 - 验证环境是否正确配置
# Quick check script - Verify environment is correctly configured

set -e

echo "=========================================="
echo "Isaac Lab + GR00T Environment Check"
echo "=========================================="
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

check_pass() {
    echo -e "${GREEN}✓${NC} $1"
}

check_fail() {
    echo -e "${RED}✗${NC} $1"
}

check_warn() {
    echo -e "${YELLOW}⚠${NC} $1"
}

# 1. 检查 NVIDIA 驱动
echo "1. Checking NVIDIA Driver..."
if command -v nvidia-smi &> /dev/null; then
    nvidia-smi --query-gpu=name,driver_version,memory.total --format=csv,noheader
    check_pass "NVIDIA Driver installed"
else
    check_fail "NVIDIA Driver not found"
    exit 1
fi
echo ""

# 2. 检查 Docker
echo "2. Checking Docker..."
if command -v docker &> /dev/null; then
    docker --version
    check_pass "Docker installed"
else
    check_fail "Docker not found"
    exit 1
fi
echo ""

# 3. 检查 NVIDIA Container Toolkit
echo "3. Checking NVIDIA Container Toolkit..."
if docker run --rm --gpus all nvidia/cuda:12.2.0-base-ubuntu22.04 nvidia-smi &> /dev/null; then
    check_pass "NVIDIA Container Toolkit working"
else
    check_fail "NVIDIA Container Toolkit not working"
    exit 1
fi
echo ""

# 4. 检查 VNC
echo "4. Checking VNC..."
if netstat -tlnp 2>/dev/null | grep -q 5901; then
    check_pass "VNC server running on port 5901"
else
    check_warn "VNC server not running (optional)"
fi

if netstat -tlnp 2>/dev/null | grep -q 6080; then
    check_pass "noVNC running on port 6080"
else
    check_warn "noVNC not running (optional)"
fi
echo ""

# 5. 检查 Isaac Sim 容器
echo "5. Checking Isaac Sim container..."
if docker ps -a | grep -q isaac-sim-gui; then
    if docker ps | grep -q isaac-sim-gui; then
        check_pass "Isaac Sim container running"
    else
        check_warn "Isaac Sim container exists but not running"
        echo "   Run: docker start isaac-sim-gui"
    fi
else
    check_warn "Isaac Sim container not found (need to create)"
fi
echo ""

# 6. 检查 Conda
echo "6. Checking Conda..."
if command -v conda &> /dev/null; then
    conda --version
    check_pass "Conda installed"
    
    # 检查 groot 环境
    if conda env list | grep -q "^groot "; then
        check_pass "groot environment exists"
    else
        check_warn "groot environment not found"
    fi
else
    check_warn "Conda not found"
fi
echo ""

# 7. 检查 Isaac-GR00T
echo "7. Checking Isaac-GR00T..."
if [ -d "$HOME/Isaac-GR00T" ]; then
    check_pass "Isaac-GR00T directory exists"
    
    # 检查模型
    if [ -d "$HOME/groot_n16_model" ]; then
        check_pass "GR00T-N1.6-3B model exists"
    else
        check_warn "GR00T-N1.6-3B model not found"
    fi
    
    if [ -d "$HOME/groot_g1_model" ]; then
        check_pass "GR00T-G1 model exists"
    else
        check_warn "GR00T-G1 model not found"
    fi
else
    check_warn "Isaac-GR00T not found"
fi
echo ""

# 8. 磁盘空间检查
echo "8. Checking disk space..."
df -h / | tail -1 | awk '{
    used=$3; 
    avail=$4; 
    use_pct=$5;
    print "   Used: " used " / Available: " avail " (" use_pct " used)"
}'

AVAIL_GB=$(df -BG / | tail -1 | awk '{print $4}' | sed 's/G//')
if [ "$AVAIL_GB" -lt 30 ]; then
    check_warn "Low disk space (< 30GB available)"
else
    check_pass "Sufficient disk space"
fi
echo ""

echo "=========================================="
echo "Check completed!"
echo "=========================================="
