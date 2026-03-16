# 🤖 多 Agent 飞书机器人系统

> 一键部署 6 个专业化 Agent 分身，实现企业级多角色协作自动化

**版本**：v1.0.0  
**作者**：OpenClaw 社区  
**创建时间**：2026-03-16  
**技能 ID**：feishu-multi-agent  
**Clawhub 分类**：效率工具

---

## 📦 技能元数据

```yaml
name: feishu-multi-agent
version: 1.0.0
description: 多 Agent 飞书机器人系统 - 6 个专业化 Agent 分身
author: OpenClaw 社区
license: MIT
tags:
  - multi-agent
  - feishu
  - automation
  - enterprise
  - productivity
```

---

## 🎯 核心功能

### 6 个专业化 Agent

| Agent | 职责 | 核心能力 |
|-------|------|----------|
| **Main** 🤖 | 主助理 | 日常对话、任务协调、日程管理 |
| **Dev** 💻 | 开发助手 | 代码编写、Debug、技术答疑 |
| **Content** ✍️ | 内容创作 | 文章写作、报告生成、营销文案 |
| **Ops** 🔧 | 运维监控 | 服务器监控、日志分析、告警通知 |
| **Law** ⚖️ | 法务合规 | 合同审核、法律咨询、风险提示 |
| **Finance** 📊 | 财务分析 | 财务报表、数据分析、预算规划 |

### 核心特性

- ✅ 一键安装配置
- ✅ 自动路由系统
- ✅ 多 Agent 协作
- ✅ 企业级部署
- ✅ Clawhub 分享

---

## 🚀 安装方式

### Clawhub 安装（推荐）

在 OpenClaw 对话中发送：
```
安装 feishu-multi-agent
```

### GitHub 安装

```bash
git clone https://github.com/openclaw/feishu-multi-agent-skill.git
mv feishu-multi-agent-skill ~/.openclaw/workspace/skills/feishu-multi-agent
cd ~/.openclaw/workspace/skills/feishu-multi-agent
bash install.sh
openclaw gateway restart
```

---

## ⚙️ 配置说明

### 飞书权限

| 权限 | 用途 | 必需 |
|------|------|------|
| `im:message` | 发送消息 | ✅ |
| `docs:doc` | 创建编辑文档 | ✅ |
| `bitable:app` | 多维表格 | ✅ |
| `calendar:calendar` | 读取日历 | ⭕ |

### 配置步骤

1. **创建飞书应用**
   - 方案 A：6 个独立应用（企业）
   - 方案 B：1 个应用多角色（个人）

2. **获取应用凭证**
   - App ID
   - App Secret
   - Verification Token
   - Encrypt Key

3. **编辑 config.json**
   ```json
   {
     "agents": {
       "main": {
         "feishu": {
           "appId": "cli_xxx",
           "appSecret": "xxx"
         }
       }
     }
   }
   ```

4. **运行安装脚本**
   ```bash
   bash install.sh
   ```

---

## 📋 使用示例

### 主助理
```
帮我安排今天的日程
提醒我下午 3 点开会
```

### 开发助手
```
写一个 Python 函数
帮我 review 这段代码
```

### 内容创作
```
帮我写一篇产品介绍文章
帮我写一份周报
```

### 运维监控
```
检查服务器状态
查看昨天的错误日志
```

### 法务合规
```
审查这份合同的风险条款
这个条款有什么法律风险
```

### 财务分析
```
分析本月的支出情况
生成财务报表
```

---

## 🔄 协作流程

### 多 Agent 协作示例

```
产品发布流程：
1. Content Agent 撰写文案
   ↓
2. Law Agent 审查合规
   ↓
3. Finance Agent 核算成本
   ↓
4. Main Agent 协调发布
```

---

## 🐛 常见问题

### Q: 路由不生效？
**A**: 检查路由配置是否启用

### Q: 消息不回复？
**A**: 检查飞书权限和事件订阅

### Q: 如何分享技能？
**A**: 配置 clawhub.yaml 后提交到 Clawhub

---

## 📞 参考资源

| 资源 | 链接 |
|------|------|
| OpenClaw 文档 | https://docs.openclaw.ai |
| 飞书开放平台 | https://open.feishu.cn |
| Clawhub | https://clawhub.ai/ |
| GitHub | https://github.com/openclaw/feishu-multi-agent-skill |

---

**最后更新**：2026-03-16  
**版本**：v1.0.0
