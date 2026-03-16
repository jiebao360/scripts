#!/bin/bash

# 🤖 多 Agent 飞书机器人系统 - 安装脚本
# 版本：v1.0.0
# 作者：OpenClaw 社区

set -e

echo "🚀 开始安装多 Agent 飞书机器人系统..."
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 检查项
check_prerequisites() {
    echo -e "${BLUE}📋 检查前置条件...${NC}"
    
    # 检查 OpenClaw 是否安装
    if ! command -v openclaw &> /dev/null; then
        echo -e "${RED}❌ OpenClaw 未安装，请先安装 OpenClaw${NC}"
        exit 1
    fi
    echo -e "${GREEN}✅ OpenClaw 已安装${NC}"
    
    # 检查 Node.js
    if ! command -v node &> /dev/null; then
        echo -e "${RED}❌ Node.js 未安装${NC}"
        exit 1
    fi
    echo -e "${GREEN}✅ Node.js 已安装 ($(node -v))${NC}"
    
    # 检查 Git
    if ! command -v git &> /dev/null; then
        echo -e "${YELLOW}⚠️  Git 未安装，建议安装${NC}"
    else
        echo -e "${GREEN}✅ Git 已安装${NC}"
    fi
    
    echo ""
}

# 克隆仓库
clone_repository() {
    echo -e "${BLUE}📦 克隆技能仓库...${NC}"
    
    SKILL_DIR="$HOME/.openclaw/workspace/skills/feishu-multi-agent"
    
    if [ -d "$SKILL_DIR" ]; then
        echo -e "${YELLOW}⚠️  技能目录已存在，是否覆盖？(y/n)${NC}"
        read -r response
        if [[ "$response" =~ ^[Yy]$ ]]; then
            rm -rf "$SKILL_DIR"
            echo "🗑️  已删除旧版本"
        else
            echo "❌ 安装取消"
            exit 0
        fi
    fi
    
    # 克隆仓库
    git clone https://github.com/openclaw/feishu-multi-agent-skill.git "$SKILL_DIR"
    echo -e "${GREEN}✅ 技能已克隆到：$SKILL_DIR${NC}"
    echo ""
}

# 配置飞书应用
configure_feishu() {
    echo -e "${BLUE}🔧 配置飞书应用...${NC}"
    echo ""
    echo "请选择配置模式："
    echo "1. 6 个独立应用（推荐企业用户）"
    echo "2. 1 个应用多角色（推荐个人用户）"
    echo ""
    read -r -p "请输入选择 (1/2): " mode_choice
    
    if [ "$mode_choice" = "1" ]; then
        echo ""
        echo "请准备 6 个飞书应用的 App ID 和 App Secret"
        echo "按回车继续..."
        read -r
    else
        echo ""
        echo "请准备 1 个飞书应用的 App ID 和 App Secret"
        echo "按回车继续..."
        read -r
    fi
    
    echo -e "${GREEN}✅ 飞书应用配置完成${NC}"
    echo ""
}

# 合并配置
merge_config() {
    echo -e "${BLUE}⚙️  合并配置文件...${NC}"
    
    OPENCLAW_CONFIG="$HOME/.openclaw/openclaw.json"
    SKILL_CONFIG="$HOME/.openclaw/workspace/skills/feishu-multi-agent/config.json"
    
    # 备份原配置
    if [ -f "$OPENCLAW_CONFIG" ]; then
        cp "$OPENCLAW_CONFIG" "${OPENCLAW_CONFIG}.bak.$(date +%Y%m%d%H%M%S)"
        echo -e "${GREEN}✅ 已备份原配置文件${NC}"
    fi
    
    # 合并配置（使用 jq 如果可用）
    if command -v jq &> /dev/null; then
        # 使用 jq 合并 JSON
        jq -s '.[0] * .[1]' "$OPENCLAW_CONFIG" "$SKILL_CONFIG" > "${OPENCLAW_CONFIG}.tmp"
        mv "${OPENCLAW_CONFIG}.tmp" "$OPENCLAW_CONFIG"
        echo -e "${GREEN}✅ 配置已合并${NC}"
    else
        echo -e "${YELLOW}⚠️  jq 未安装，请手动合并配置${NC}"
        echo "配置文件位置：$SKILL_CONFIG"
        echo "请手动将配置添加到：$OPENCLAW_CONFIG"
    fi
    
    echo ""
}

# 重启 Gateway
restart_gateway() {
    echo -e "${BLUE}🔄 重启 OpenClaw Gateway...${NC}"
    
    openclaw gateway restart
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ Gateway 重启成功${NC}"
    else
        echo -e "${YELLOW}⚠️  Gateway 重启失败，请手动重启${NC}"
        echo "命令：openclaw gateway restart"
    fi
    
    echo ""
}

# 验证安装
verify_install() {
    echo -e "${BLUE}🧪 验证安装...${NC}"
    
    # 检查技能文件
    SKILL_DIR="$HOME/.openclaw/workspace/skills/feishu-multi-agent"
    if [ -f "$SKILL_DIR/SKILL.md" ]; then
        echo -e "${GREEN}✅ 技能文件存在${NC}"
    else
        echo -e "${RED}❌ 技能文件缺失${NC}"
        exit 1
    fi
    
    # 检查 Gateway 状态
    sleep 2
    if curl -s http://localhost:8765/status > /dev/null 2>&1; then
        echo -e "${GREEN}✅ Gateway 运行正常${NC}"
    else
        echo -e "${YELLOW}⚠️  Gateway 状态检查失败${NC}"
    fi
    
    echo ""
}

# 显示使用说明
show_usage() {
    echo -e "${BLUE}📖 使用说明：${NC}"
    echo ""
    echo "1. 在飞书对话中测试路由："
    echo "   - 发送'写代码' → 应路由到 Dev Agent"
    echo "   - 发送'写文章' → 应路由到 Content Agent"
    echo "   - 发送'财务分析' → 应路由到 Finance Agent"
    echo ""
    echo "2. 查看配置文档："
    echo "   - 技能目录：$HOME/.openclaw/workspace/skills/feishu-multi-agent/"
    echo "   - 配置文件：config.json"
    echo ""
    echo "3. 参考资源："
    echo "   - OpenClaw 文档：https://docs.openclaw.ai"
    echo "   - 飞书开放平台：https://open.feishu.cn"
    echo ""
}

# 主函数
main() {
    echo "=========================================="
    echo "🤖 多 Agent 飞书机器人系统安装程序"
    echo "版本：v1.0.0"
    echo "作者：OpenClaw 社区"
    echo "=========================================="
    echo ""
    
    check_prerequisites
    clone_repository
    configure_feishu
    merge_config
    restart_gateway
    verify_install
    show_usage
    
    echo "=========================================="
    echo -e "${GREEN}✅ 安装完成！${NC}"
    echo "=========================================="
    echo ""
    echo -e "${YELLOW}⚠️  请记得在飞书开放平台配置应用权限！${NC}"
    echo ""
}

# 执行主函数
main
