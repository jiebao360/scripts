# 🤖 多 Agent 飞书机器人系统

> 配置飞书机器人名称、应用凭证（App ID、App Secret）、大模型名称，自动匹配技能，创建多 Agent 系统。支持 7 种 Agent 类型。支持跨平台自动安装（macOS/Linux/Windows）

**版本**：v3.0.1  
**作者**：OpenClaw 来合火  
**创建时间**：2026-03-17  
**GitHub**：https://github.com/jiebao360/feishu-multi-agent  
**Clawhub**：feishu-multi-agent

---

## 📦 技能介绍

这个技能帮助你快速配置飞书机器人和多 Agent 系统，支持自定义机器人名称、应用凭证、大模型名称，自动匹配 7 种 Agent 类型，跨平台自动安装。

### 核心能力

- ✅ 配置飞书机器人名称（可自定义）
- ✅ 配置应用凭证（App ID、App Secret）
- ✅ 配置大模型名称（可指定或自动配置）
- ✅ 自动匹配技能（根据机器人名称）
- ✅ 支持 7 种 Agent 类型
- ✅ 创建对应名称的机器人
- ✅ 一键自动安装（跨平台）

---

## 🎯 7 个 Agent 类型

| Agent | 职责 | 默认模型 | 推荐技能 |
|-------|------|----------|----------|
| **Note** | 第二大脑笔记虾（知识管理、素材提供） | doubao-pro | web-search, file-reading, knowledge-management |
| **Main** | 主助理 | doubao | elite-longterm-memory, content-collector |
| **Dev** | 开发助手 | doubao-pro | code-analyzer, debug-helper |
| **Content** | 内容创作 | doubao | article-writer, ai-daily-news |
| **Ops** | 运维监控 | doubao | server-monitor, log-analyzer |
| **Law** | 法务合规 | doubao-pro | contract-reviewer, legal-advisor |
| **Finance** | 财务分析 | doubao-pro | financial-analyzer, budget-planner |

---

## 🚀 安装方式

### 方式一：Clawhub 安装
```
安装 feishu-multi-agent
```

### 方式二：GitHub 安装
```
安装 https://github.com/jiebao360/feishu-multi-agent
```

### 方式三：自动安装脚本

**macOS / Linux**:
```bash
curl -fsSL https://raw.githubusercontent.com/jiebao360/feishu-multi-agent/main/install.sh | bash
```

**Windows**:
```powershell
# 在 Git Bash 中
curl -fsSL https://raw.githubusercontent.com/jiebao360/feishu-multi-agent/main/install.bat -o install.bat
./install.bat
```

---

## 📋 配置说明

### 前置要求

- ✅ OpenClaw 已安装并运行
- ✅ 飞书授权已完成
- ✅ 飞书 Bot 有以下权限：
  - `im:message`
  - `im:message:send_as_bot`
  - `docs:doc`

### 配置步骤

1. **运行配置脚本**
   ```bash
   cd ~/.openclaw/workspace/skills/feishu-multi-agent
   bash scripts/configure-bot.sh
   ```

2. **按提示输入**：
   - 机器人名称（默认：多 Agent 助手）
   - App ID 和 App Secret
   - 大模型名称（默认：doubao）
   - 选择要创建的 Agent（直接回车自动匹配）

3. **验证安装**
   ```bash
   ls -la ~/.openclaw/workspace/skills/feishu-multi-agent/
   openclaw status
   ```

---

## 🔄 自动匹配规则

### 根据机器人名称自动匹配

| 机器人名称包含 | 自动匹配 Agent |
|---------------|---------------|
| 内容、创作、Content | Note + Content（笔记虾 + 内容创作） |
| 开发、Dev、技术 | Note + Dev（笔记虾 + 开发助手） |
| 运维、Ops、监控 | Note + Ops（笔记虾 + 运维监控） |
| 法务、Law、合规 | Note + Law（笔记虾 + 法务合规） |
| 财务、Finance、分析 | Note + Finance（笔记虾 + 财务分析） |
| 助理、Main、主 | Note + Main（笔记虾 + 主助理） |
| 多 Agent、全能、全部 | 全部 7 个 Agent |
| 其他 | Note + Main（默认：笔记虾 + 主助理） |

**重要**：自动匹配时都会包含第二大脑笔记虾，确保知识管理能力。

---

## 📞 参考资源

| 资源 | 链接 |
|------|------|
| GitHub 仓库 | https://github.com/jiebao360/feishu-multi-agent |
| OpenClaw 文档 | https://docs.openclaw.ai |
| 飞书开放平台 | https://open.feishu.cn |
| Clawhub 技能站 | https://clawhub.ai/ |

---

**作者**：OpenClaw 来合火  
**最后更新**：2026-03-17  
**版本**：v3.0.1
