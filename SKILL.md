# 🤖 OpenClaw 多 Agent 飞书机器人系统技能包

> 一键安装 6 个专业化 Agent 分身：主助理、开发助手、内容创作、运维监控、法务合规、财务分析
**版本**：v1.0.0
**作者**：OpenClaw 社区
**创建时间**：2026-03-16
**GitHub**：https://github.com/openclaw/feishu-multi-agent-skill

---

## 📦 技能介绍

### 核心能力

- ✅ 一键配置 6 个 Agent 角色
- ✅ 自动路由系统（关键词匹配）
- ✅ 多 Agent 协作流程
- ✅ 飞书应用配置模板
- ✅ openclaw.json 完整配置
- ✅ 企业级部署方案

### 6 个 Agent 角色

| Agent | 职责 | 适用场景 |
|-------|------|----------|
| **Main** | 主助理，日常对话、任务协调 | 个人助理、日程管理 |
| **Dev** | 开发助手，代码相关 | 编程、Debug、代码审查 |
| **Content** | 内容创作，文案写作 | 文章、报告、营销文案 |
| **Ops** | 运维监控，系统管理 | 服务器监控、日志分析 |
| **Law** | 法务合规，合同审查 | 合同审核、法律咨询 |
| **Finance** | 财务分析，报表生成 | 财务报表、数据分析 |

---

## 🚀 快速安装

### 方式一：Clawhub 安装（推荐）

在 OpenClaw 对话中发送：
```
安装 https://github.com/openclaw/feishu-multi-agent-skill
```

### 方式二：GitHub 安装

```bash
# 1. 克隆仓库
git clone https://github.com/openclaw/feishu-multi-agent-skill.git

# 2. 移动到 skills 目录
mv feishu-multi-agent-skill ~/.openclaw/workspace/skills/feishu-multi-agent

# 3. 重启 Gateway
openclaw gateway restart
```

### 方式三：手动安装

1. 下载 ZIP 压缩包
2. 解压到 `~/.openclaw/workspace/skills/` 目录
3. 重命名为 `feishu-multi-agent`
4. 重启 Gateway

---

## ⚙️ 配置说明

### 前置要求

- ✅ OpenClaw 已安装并运行
- ✅ 飞书授权已完成
- ✅ 飞书 Bot 有多维表格权限

### 需要的飞书权限

| 权限 | 用途 |
|------|------|
| `im:message` | 发送消息 |
| `docs:doc` | 创建和编辑文档 |
| `bitable:app` | 多维表格应用管理 |
| `calendar:calendar` | 读取日历（可选） |

### 配置步骤

#### 1. 准备飞书应用

**方案 A：6 个独立应用**（推荐企业用户）
- 创建 6 个飞书应用
- 每个应用对应一个 Agent
- 获取每个应用的 App ID 和 Secret

**方案 B：1 个应用多角色**（推荐个人用户）
- 创建 1 个飞书应用
- 在 openclaw.json 中配置多角色
- 使用路由规则分配消息

#### 2. 编辑配置文件

编辑 `~/.openclaw/workspace/skills/feishu-multi-agent/config.json`：

```json
{
  "gateway": {
    "port": 8765,
    "host": "0.0.0.0"
  },
  "agents": {
    "main": {
      "name": "主助理",
      "role": "日常对话、日程管理、任务协调",
      "model": "doubao",
      "thinking": "off",
      "feishu": {
        "appId": "cli_xxx",
        "appSecret": "xxx"
      }
    },
    "dev": {
      "name": "开发助手",
      "role": "代码编写、Debug、技术答疑",
      "model": "doubao-pro",
      "thinking": "on",
      "feishu": {
        "appId": "cli_xxx",
        "appSecret": "xxx"
      }
    },
    "content": {
      "name": "内容创作",
      "role": "文章写作、报告生成",
      "model": "doubao",
      "thinking": "on",
      "feishu": {
        "appId": "cli_xxx",
        "appSecret": "xxx"
      }
    },
    "ops": {
      "name": "运维监控",
      "role": "服务器监控、日志分析",
      "model": "doubao",
      "thinking": "off",
      "feishu": {
        "appId": "cli_xxx",
        "appSecret": "xxx"
      }
    },
    "law": {
      "name": "法务合规",
      "role": "合同审核、法律咨询",
      "model": "doubao-pro",
      "thinking": "on",
      "feishu": {
        "appId": "cli_xxx",
        "appSecret": "xxx"
      }
    },
    "finance": {
      "name": "财务分析",
      "role": "财务报表、数据分析",
      "model": "doubao-pro",
      "thinking": "on",
      "feishu": {
        "appId": "cli_xxx",
        "appSecret": "xxx"
      }
    }
  },
  "routing": {
    "enabled": true,
    "default": "main",
    "rules": [
      {
        "name": "开发相关",
        "pattern": "代码 | 编程|debug| 开发 | 技术|api",
        "agent": "dev",
        "priority": 1
      },
      {
        "name": "内容创作",
        "pattern": "写文章 | 报告 | 文案 | 内容 | 创作",
        "agent": "content",
        "priority": 2
      },
      {
        "name": "运维相关",
        "pattern": "服务器 | 监控 | 部署 | 运维 | 日志",
        "agent": "ops",
        "priority": 3
      },
      {
        "name": "法务相关",
        "pattern": "合同 | 法律 | 合规 | 风险 | 审核",
        "agent": "law",
        "priority": 4
      },
      {
        "name": "财务相关",
        "pattern": "财务 | 报表 | 数据 | 预算 | 分析",
        "agent": "finance",
        "priority": 5
      }
    ]
  }
}
```

#### 3. 应用配置到 openclaw.json

运行安装脚本：
```bash
cd ~/.openclaw/workspace/skills/feishu-multi-agent
bash install.sh
```

或手动合并配置：
```bash
# 备份原配置
cp ~/.openclaw/openclaw.json ~/.openclaw/openclaw.json.bak

# 合并配置
cat config.json >> ~/.openclaw/openclaw.json
```

#### 4. 重启 Gateway

```bash
openclaw gateway restart
```

---

## 🧪 测试验证

### 基础验证

```bash
# 检查 Gateway 状态
curl http://localhost:8765/status

# 查看已加载技能
ls -la ~/.openclaw/workspace/skills/
```

### 功能测试

在飞书对话中测试：

**测试 Main Agent**：
```
你：今天天气如何？
```

**测试 Dev Agent**：
```
你：写一个 Python 函数，计算斐波那契数列
```

**测试 Content Agent**：
```
你：写一篇关于 AI 发展的短文
```

**测试路由规则**：
```
你：帮我写代码 → 应路由到 Dev
你：写篇文章 → 应路由到 Content
你：财务分析 → 应路由到 Finance
```

---

## 📋 使用示例

### 示例 1：AI 内容生产流水线

```
你：创建一个 AI 内容生产流程

系统自动配置：
Content Agent（创作） → Main Agent（审核） → 飞书推送
```

### 示例 2：项目开发流水线

```
你：配置项目开发流程

系统自动配置：
Dev Agent（编码） → Dev Agent（测试） → Ops Agent（部署）
```

### 示例 3：财务报告流水线

```
你：配置财务报告流程

系统自动配置：
Finance Agent（数据收集） → Finance Agent（分析） → Main Agent（汇报）
```

---

## 🐛 常见问题

### Q1: 路由不生效？

**原因**：
1. 路由规则未启用
2. 优先级配置错误
3. 关键词不匹配

**解决方案**：
```json
{
  "routing": {
    "enabled": true,
    "rules": [
      {
        "pattern": "关键词",
        "priority": 1
      }
    ]
  }
}
```

### Q2: 飞书消息不回复？

**原因**：
1. 事件订阅未配置
2. Request URL 错误
3. 权限未开通

**解决方案**：
1. 检查事件订阅配置
2. 验证 Request URL 可访问
3. 确认权限已开通

### Q3: Agent 配置冲突？

**解决方案**：
1. 每个 Agent 使用独立应用
2. App ID 不要重复
3. 技能配置分离

### Q4: 安装失败？

**解决方案**：
```bash
# 1. 检查网络
ping github.com

# 2. 手动下载
wget https://github.com/openclaw/feishu-multi-agent-skill/archive/main.zip
unzip main.zip -d ~/.openclaw/workspace/skills/

# 3. 重启 Gateway
openclaw gateway restart
```

---

## 📁 文件结构

```
feishu-multi-agent-skill/
├── SKILL.md                 # 技能描述文件
├── config.json              # 配置文件模板
├── install.sh               # 安装脚本
├── README.md                # 使用说明
├── _meta.json               # 元数据
├── references/              # 参考文档
│   ├── multi-agent-guide.md
│   └── routing-rules.md
├── scripts/                 # 执行脚本
│   ├── setup-agents.sh
│   └── test-routing.sh
└── assets/                  # 资源文件
    └── logo.png
```

---

## 🔗 参考资源

| 资源 | 链接 |
|------|------|
| OpenClaw 文档 | https://docs.openclaw.ai |
| 时安分身术教程 | https://my.feishu.cn/wiki/On0PwvZubivXB2kJboFc9LsFnBf |
| 多 Agent 配置指南 | https://my.feishu.cn/docx/Qj46dEvfvoSuZOx0vUvcWIcGnyd |
| 飞书开放平台 | https://open.feishu.cn |
| Clawhub 技能站 | https://clawhub.ai/ |

---

## 📝 更新日志

### v1.0.0 (2026-03-16)

- ✅ 初始版本发布
- ✅ 6 个 Agent 角色配置
- ✅ 自动路由系统
- ✅ 多 Agent 协作流程
- ✅ 飞书应用配置模板
- ✅ 完整安装脚本

---

## 👥 贡献者

- **作者**：OpenClaw 社区
- **基于**：时安分身术教程 + 多 Agent 配置指南
- **维护**：OpenClaw 社区团队

---

## 📄 许可证

MIT License - 开源免费使用

---

_一键安装多 Agent 系统，让 OpenClaw 拥有 6 个专业化分身！_ 🦞🤖

**最后更新**：2026-03-16
