# 🤖 多 Agent 飞书机器人系统技能包

> 一键安装 6 个专业化 Agent 分身，实现复杂业务自动化

**版本**：v1.0.0  
**作者**：OpenClaw 社区  
**许可证**：MIT

---

## 📦 技能介绍

这个技能包让你的 OpenClaw 拥有 6 个专业化分身：

| Agent | 职责 | 适用场景 |
|-------|------|----------|
| **Main** | 主助理 | 日常对话、任务协调 |
| **Dev** | 开发助手 | 编程、Debug、代码审查 |
| **Content** | 内容创作 | 文章、报告、营销文案 |
| **Ops** | 运维监控 | 服务器监控、日志分析 |
| **Law** | 法务合规 | 合同审核、法律咨询 |
| **Finance** | 财务分析 | 财务报表、数据分析 |

### 核心能力

- ✅ 一键配置 6 个 Agent 角色
- ✅ 自动路由系统（关键词匹配）
- ✅ 多 Agent 协作流程
- ✅ 飞书应用配置模板
- ✅ openclaw.json 完整配置
- ✅ 企业级部署方案

---

## 🚀 快速安装

### 方式一：对话安装（推荐）

在 OpenClaw 对话中发送：
```
安装 https://github.com/openclaw/feishu-multi-agent-skill
```

### 方式二：命令行安装

```bash
# 1. 克隆仓库
git clone https://github.com/openclaw/feishu-multi-agent-skill.git

# 2. 移动到 skills 目录
mv feishu-multi-agent-skill ~/.openclaw/workspace/skills/feishu-multi-agent

# 3. 运行安装脚本
cd ~/.openclaw/workspace/skills/feishu-multi-agent
bash install.sh

# 4. 重启 Gateway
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

### 配置步骤

#### 1. 准备飞书应用

**方案 A**：6 个独立应用（企业用户）  
**方案 B**：1 个应用多角色（个人用户）

#### 2. 编辑配置文件

编辑 `config.json`，填入你的飞书应用信息：
- App ID
- App Secret
- Verification Token
- Encrypt Key

#### 3. 运行安装脚本

```bash
bash install.sh
```

#### 4. 验证安装

```bash
# 检查 Gateway 状态
curl http://localhost:8765/status

# 查看已加载技能
ls -la ~/.openclaw/workspace/skills/
```

---

## 🧪 测试验证

在飞书对话中测试：

**测试 Dev Agent**：
```
写一个 Python 函数，计算斐波那契数列
```

**测试 Content Agent**：
```
写一篇关于 AI 发展的短文
```

**测试路由规则**：
```
帮我写代码 → 应路由到 Dev
写篇文章 → 应路由到 Content
财务分析 → 应路由到 Finance
```

---

## 📁 文件结构

```
feishu-multi-agent/
├── SKILL.md              # 技能描述
├── _meta.json            # 元数据
├── config.json           # 配置模板
├── install.sh            # 安装脚本
├── README.md             # 使用说明
├── references/           # 参考文档
│   └── multi-agent-guide.md
└── scripts/              # 执行脚本
    ├── setup-agents.sh
    └── test-routing.sh
```

---

## 🐛 常见问题

### Q1: 路由不生效？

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

**解决方案**：
1. 检查事件订阅配置
2. 验证 Request URL 可访问
3. 确认权限已开通

### Q3: 安装失败？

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
