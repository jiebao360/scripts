# 🤖 多 Agent 飞书机器人系统

> 配置飞书机器人名称、应用凭证（App ID、App Secret）、大模型名称，自动匹配技能，创建多 Agent 系统。支持跨平台自动安装（macOS/Linux/Windows）

**版本**：v3.0.0  
**作者**：OpenClaw 来合火  
**创建时间**：2026-03-17  
**GitHub**：https://github.com/jiebao360/feishu-multi-agent  
**Clawhub**：feishu-multi-agent

---

## 📦 技能介绍

这个技能帮助你快速配置飞书机器人和多 Agent 系统，支持自定义机器人名称、应用凭证、大模型名称，自动匹配技能，跨平台自动安装。

### 核心能力

- ✅ 配置飞书机器人名称（可自定义）
- ✅ 配置应用凭证（App ID、App Secret）
- ✅ 配置大模型名称（可指定或自动配置）
- ✅ 自动匹配技能（根据机器人名称）
- ✅ 创建对应名称的机器人
- ✅ 支持 6 种 Agent 类型
- ✅ 生成本地 md 文档
- ✅ 生成飞书文档
- ✅ 一键自动安装（跨平台）

### 支持的 Agent 类型

| Agent | 职责 | 默认模型 | 推荐技能 |
|-------|------|----------|----------|
| **Main** | 主助理 | doubao | elite-longterm-memory, content-collector |
| **Dev** | 开发助手 | doubao-pro | code-analyzer, debug-helper |
| **Content** | 内容创作 | doubao | article-writer, ai-daily-news |
| **Ops** | 运维监控 | doubao | server-monitor, log-analyzer |
| **Law** | 法务合规 | doubao-pro | contract-reviewer, legal-advisor |
| **Finance** | 财务分析 | doubao-pro | financial-analyzer, budget-planner |

---

## 🚀 安装方式

### 方式一：Clawhub 安装（最简单）

在 OpenClaw 对话中发送：
```
安装 feishu-multi-agent
```

### 方式二：GitHub 安装

在 OpenClaw 对话中发送：
```
安装 https://github.com/jiebao360/feishu-multi-agent
```

### 方式三：自动安装脚本（推荐）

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

### 方式四：命令行安装

```bash
# 1. 克隆仓库
git clone https://github.com/jiebao360/feishu-multi-agent.git

# 2. 移动到 skills 目录
mv feishu-multi-agent ~/.openclaw/workspace/skills/feishu-multi-agent

# 3. 运行配置脚本
cd ~/.openclaw/workspace/skills/feishu-multi-agent
bash scripts/configure-bot.sh

# 4. 重启 Gateway
openclaw gateway restart
```

---

## ⚙️ 配置说明

### 前置要求

- ✅ OpenClaw 已安装并运行
- ✅ 飞书授权已完成
- ✅ 飞书 Bot 有以下权限：
  - `im:message`
  - `im:message:send_as_bot`
  - `docs:doc`

### 配置步骤

#### 1. 运行配置脚本

```bash
cd ~/.openclaw/workspace/skills/feishu-multi-agent
bash scripts/configure-bot.sh
```

配置脚本会自动：
1. 配置机器人名称
2. 配置飞书应用凭证
3. 配置大模型名称
4. 自动匹配 Agent
5. 生成配置文件
6. 生成本地文档

#### 2. 验证安装

```bash
# 检查技能文件
ls -la ~/.openclaw/workspace/skills/feishu-multi-agent/

# 检查配置文件
ls -la ~/.openclaw/workspace-main/bot-configs/

# 检查 Gateway 状态
openclaw status
```

---

## 📋 使用方式

### 方式一：对话配置（推荐）

在已经配置好的飞书机器人对话中对龙虾说：

```
配置飞书机器人

机器人名称：内容创作
飞书应用凭证：
- App ID: cli_xxx
- App Secret: xxx
大模型名称：doubao（可以指定已经配置好的模型，也可以为空自动配置默认大模型）

创建以下对应名称的机器人：
- Content Agent（内容创作）
如果为空，自动匹配为机器人名称的技能
```

### 方式二：使用配置脚本

```bash
cd ~/.openclaw/workspace/skills/feishu-multi-agent
bash scripts/configure-bot.sh
```

按提示输入：
1. 机器人名称（默认：多 Agent 助手）
2. App ID 和 App Secret
3. 大模型名称（默认：doubao）
4. 选择要创建的 Agent（直接回车自动匹配）

---

## 🎯 配置流程

### 步骤 1：配置机器人名称

```
请输入机器人名称（默认：多 Agent 助手）：内容创作
✅ 机器人名称：内容创作
```

### 步骤 2：配置飞书应用凭证

```
App ID（必填）：cli_xxx
App Secret（必填）：xxx
✅ 飞书应用凭证已配置
```

### 步骤 3：配置大模型名称

```
配置大模型名称
提示：可以指定已经配置好的模型，也可以为空自动配置默认大模型
大模型名称（默认：doubao）：doubao
✅ 大模型名称：doubao
```

### 步骤 4：选择要创建的 Agent

```
请选择要创建的 Agent（输入序号，多个用逗号分隔）：
  [1] Main - 主助理
  [2] Dev - 开发助手
  [3] Content - 内容创作
  [4] Ops - 运维监控
  [5] Law - 法务合规
  [6] Finance - 财务分析
  [0] 自动匹配（根据机器人名称自动匹配）

选择（直接回车自动匹配）：
🤖 自动匹配 Agent...
✅ 自动匹配：Content Agent（内容创作）
```

### 步骤 5：自动生成

系统自动：
1. 生成 `bot-config_TIMESTAMP.json` - Agent 配置
2. 生成 `bot-setup_TIMESTAMP.md` - 本地文档
3. 准备飞书文档创建指令

---

## 🔄 自动匹配规则

### 根据机器人名称自动匹配

| 机器人名称包含 | 自动匹配 Agent |
|---------------|---------------|
| 内容、创作、Content | Content Agent（内容创作） |
| 开发、Dev、技术 | Dev Agent（开发助手） |
| 运维、Ops、监控 | Ops Agent（运维监控） |
| 法务、Law、合规 | Law Agent（法务合规） |
| 财务、Finance、分析 | Finance Agent（财务分析） |
| 助理、Main、主 | Main Agent（主助理） |
| 其他 | 默认 Content Agent（内容创作） |

---

## 📁 生成的文档

### 配置文件（JSON）

位置：`~/.openclaw/workspace-main/bot-configs/bot-config_TIMESTAMP.json`

```json
{
  "robot_name": "内容创作",
  "app_id": "cli_xxx",
  "app_secret": "xxx",
  "model": "doubao",
  "created_at": "2026-03-17T01:30:00+08:00",
  "agents": [
    {
      "name": "内容创作 - Content Agent",
      "role": "文章写作、报告生成、营销文案",
      "model": "doubao",
      "thinking": "on",
      "feishu": {
        "appId": "cli_xxx",
        "appSecret": "xxx"
      },
      "skills": ["article-writer", "ai-daily-news"],
      "keywords": "写文章、报告、文案、内容、创作"
    }
  ],
  "routing": {
    "enabled": true,
    "default": "content"
  }
}
```

### 本地文档（Markdown）

位置：`~/.openclaw/workspace-main/bot-configs/bot-setup_TIMESTAMP.md`

```markdown
# 🤖 飞书机器人配置文档

## 📋 基本信息

| 配置项 | 值 |
|--------|-----|
| **机器人名称** | 内容创作 |
| **飞书 App ID** | cli_xxx |
| **大模型** | doubao |
| **Agent 数量** | 1 |

## 🤖 已创建的 Agent

### 1. 内容创作 - Content Agent

- **职责**：文章写作、报告生成
- **模型**：doubao
- **技能**：article-writer, ai-daily-news
```

---

## 📁 文件结构

```
feishu-multi-agent/
├── SKILL.md                    # 技能描述
├── _meta.json                  # 技能元数据
├── README.md                   # 使用说明
├── install.sh                  # macOS/Linux 安装脚本
├── install.bat                 # Windows 安装脚本
├── scripts/
│   ├── configure-bot.sh        # 配置脚本
│   ├── generate-md-doc.sh      # MD 文档生成脚本
│   ├── generate-feishu-doc.sh  # 飞书文档生成脚本
│   ├── match-skills.sh         # 技能匹配脚本
│   └── test.sh                 # 测试脚本
└── output/                     # 生成的文件（运行时创建）
    ├── bot-config_TIMESTAMP.json
    └── bot-setup_TIMESTAMP.md
```

---

## 🐛 常见问题

### Q1: 配置失败？

**原因**：
1. App ID 或 Secret 错误
2. 飞书权限未开通
3. 网络问题

**解决方案**：
1. 检查凭证是否正确
2. 确认飞书权限已开通
3. 检查网络连接

### Q2: 自动匹配失败？

**解决方案**：
1. 检查机器人名称是否正确
2. 手动选择 Agent
3. 查看匹配规则

### Q3: 大模型配置失败？

**解决方案**：
1. 检查模型名称是否正确
2. 使用默认模型（doubao）
3. 查看 OpenClaw 配置

---

## 📞 参考资源

| 资源 | 链接 |
|------|------|
| GitHub 仓库 | https://github.com/jiebao360/feishu-multi-agent |
| OpenClaw 文档 | https://docs.openclaw.ai |
| 飞书开放平台 | https://open.feishu.cn |
| Clawhub 技能站 | https://clawhub.ai/ |

---

## 📝 更新日志

### v3.0.0 (2026-03-17 整合版)

- ✅ 整合飞书机器人配置助手所有能力
- ✅ 支持自定义机器人名称
- ✅ 支持大模型名称配置（可指定或自动配置）
- ✅ 自动匹配 Agent（根据机器人名称）
- ✅ 创建对应名称的机器人
- ✅ 跨平台自动安装（macOS/Linux/Windows）
- ✅ 自动检测 OpenClaw 安装路径
- ✅ 优化配置流程
- ✅ 优化脚本交互

### v1.0.0 (2026-03-16)

- ✅ 初始版本发布
- ✅ 支持 6 个 Agent 角色
- ✅ 自动路由系统
- ✅ 多 Agent 协作流程

---

## 👥 贡献者

- **作者**：OpenClaw 来合火

---

## 📄 许可证

MIT License - 开源免费使用

---

_一键配置飞书机器人，让 OpenClaw 拥有专业化分身！_ 🤖✨

**最后更新**：2026-03-17  
**版本**：v3.0.0
