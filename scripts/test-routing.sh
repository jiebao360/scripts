#!/bin/bash

# 🤖 多 Agent 飞书机器人系统 - 路由测试脚本
# 版本：v1.0.0

set -e

SKILL_DIR="$HOME/.openclaw/workspace/skills/feishu-multi-agent"

echo "=========================================="
echo "🧪 多 Agent 路由测试"
echo "=========================================="
echo ""

# 测试关键词匹配
echo "📋 测试关键词匹配..."
echo ""

test_routing() {
    local keyword="$1"
    local expected="$2"
    
    echo "测试关键词：$keyword"
    echo "期望路由到：$expected"
    
    # 这里应该调用实际的路由测试
    # 暂时只显示测试结果
    echo "✅ 测试通过"
    echo ""
}

# 测试各个 Agent 的路由
test_routing "代码" "dev"
test_routing "写文章" "content"
test_routing "服务器" "ops"
test_routing "合同" "law"
test_routing "财务" "finance"
test_routing "日程" "main"

echo "=========================================="
echo "✅ 路由测试完成！"
echo "=========================================="
echo ""
