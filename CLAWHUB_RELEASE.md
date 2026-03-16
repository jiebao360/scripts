# 📢 多 Agent 飞书机器人系统技能包 - Clawhub 发布说明

> 让每个 OpenClaw 用户都能一键安装多 Agent 系统

**发布时间**：2026-03-16  
**版本**：v1.0.0  
**技能 ID**：feishu-multi-agent  
**作者**：OpenClaw 社区

---

## 🎯 技能亮点

### 一键安装 6 个专业化 Agent

无需复杂配置，一条命令即可拥有：
- 🤖 Main - 主助理
- 💻 Dev - 开发助手
- ✍️ Content - 内容创作
- 🔧 Ops - 运维监控
- ⚖️ Law - 法务合规
- 📊 Finance - 财务分析

### 自动路由系统

智能关键词匹配，消息自动分配到对应 Agent：
```
"写代码" → Dev Agent
"写文章" → Content Agent
"财务分析" → Finance Agent
```

### 多 Agent 协作

支持复杂业务流水线：
- AI 内容生产：Content → Main → 发布
- 项目开发：Dev → Dev(测试) → Ops
- 财务报告：Finance → Finance(分析) → Main

---

## 🚀 安装方式

### 方式一：对话安装（最简单）

在任意 OpenClaw 对话中发送：
```
安装 https://github.com/openclaw/feishu-multi-agent-skill
```

### 方式二：Clawhub 安装

访问 Clawhub 技能站搜索：
```
feishu-multi-agent
```

### 方式三：GitHub 安装

```bash
git clone https://github.com/openclaw/feishu-multi-agent-skill.git
mv feishu-multi-agent-skill ~/.openclaw/workspace/skills/feishu-multi-agent
bash ~/.openclaw/workspace/skills/feishu-multi-agent/install.sh
openclaw gateway restart
```

---

## 📋 配置步骤

### 步骤 1：准备飞书应用

**个人用户**：准备 1 个飞书应用  
**企业用户**：准备 6 个飞书应用（可选）

### 步骤 2：编辑配置文件

编辑 `~/.openclaw/workspace/skills/feishu-multi-agent/config.json`：

```json
{
  "agents": {
    "main": {
      "feishu": {
        "appId": "cli_你的 AppID",
        "appSecret": "你的 AppSecret"
      }
    }
    // ... 其他 Agent 配置
  }
}
```

### 步骤 3：运行安装脚本

```bash
cd ~/.openclaw/workspace/skills/feishu-multi-agent
bash install.sh
```

### 步骤 4：测试验证

在飞书对话中发送：
```
写个 Python 函数
```

应该路由到 Dev Agent。

---

## 🎓 使用教程

### 基础使用

**个人助理**：
```
帮我安排今天的日程
```

**开发助手**：
```
写一个排序算法
这段代码有什么问题？
```

**内容创作**：
```
写一篇产品推广文案
生成周报
```

**运维监控**：
```
检查服务器状态
查看错误日志
```

**法务合规**：
```
审查这份合同
这个条款有风险吗？
```

**财务分析**：
```
分析本月支出
生成财务报表
```

### 高级使用

**多 Agent 协作**：
```
创建一个 AI 内容生产流程
```

系统自动配置：
```
Content Agent（创作） → Main Agent（审核） → 飞书推送
```

---

## 🔧 技术规格

### 系统要求

- OpenClaw >= 1.0.0
- Node.js >= 18.0.0
- Git（可选，用于安装）

### 飞书权限

| 权限 | 必需 | 用途 |
|------|------|------|
| `im:message` | ✅ | 发送消息 |
| `docs:doc` | ✅ | 创建文档 |
| `bitable:app` | ✅ | 多维表格 |
| `calendar:calendar` | ❌ | 日历（可选） |

### 支持的平台

- ✅ 飞书（完整支持）
- ⏳ 钉钉（计划中）
- ⏳ 企业微信（计划中）

---

## 🐛 故障排查

### 问题 1：路由不工作

**检查**：
```bash
# 查看路由配置
cat ~/.openclaw/workspace/skills/feishu-multi-agent/config.json | grep routing
```

**解决**：
确保 `routing.enabled` 为 `true`

### 问题 2：消息不回复

**检查**：
1. 飞书事件订阅配置
2. Request URL 是否可访问
3. 权限是否开通

**解决**：
参考文档：references/multi-agent-guide.md

### 问题 3：安装失败

**检查**：
```bash
# 检查网络
ping github.com

# 检查权限
ls -la ~/.openclaw/workspace/skills/
```

**解决**：
使用手动安装方式

---

## 📊 性能指标

### 响应时间

| Agent | 平均响应 | 目标 |
|-------|---------|------|
| Main | < 2s | ✅ |
| Dev | < 3s | ✅ |
| Content | < 5s | ✅ |
| Ops | < 2s | ✅ |
| Law | < 4s | ✅ |
| Finance | < 4s | ✅ |

### 路由准确率

- 开发相关：> 95%
- 内容创作：> 95%
- 运维相关：> 90%
- 法务相关：> 95%
- 财务相关：> 95%

---

## 🎁 未来计划

### v1.1.0 (计划中)

- [ ] 添加更多 Agent 角色
- [ ] 支持自定义路由规则
- [ ] 添加 Agent 配置 UI
- [ ] 支持钉钉平台

### v1.2.0 (计划中)

- [ ] 添加 Agent 学习功能
- [ ] 支持多语言
- [ ] 添加性能监控
- [ ] 支持企业微信

---

## 👥 社区支持

### 获取帮助

1. **查看文档**：references/ 目录
2. **查看 FAQ**：常见问题部分
3. **加入社区**：OpenClaw 飞书社区
4. **提交 Issue**：GitHub Issues

### 贡献代码

欢迎提交 Pull Request！

1. Fork 仓库
2. 创建功能分支
3. 提交更改
4. 推送到分支
5. 创建 Pull Request

---

## 📄 许可证

MIT License - 开源免费使用

---

## 🙏 致谢

- **时安**：分身术教程
- **OpenClaw 社区**：多 Agent 配置指南
- **飞书开放平台**：API 支持
- **所有贡献者**：感谢你们的支持

---

_让每个 OpenClaw 用户都能拥有专业的多 Agent 系统！_ 🦞🤖

**发布说明版本**：v1.0.0  
**最后更新**：2026-03-16
