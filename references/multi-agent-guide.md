# 📚 多 Agent 飞书机器人系统参考文档

## 目录

1. [路由规则配置](#路由规则配置)
2. [Agent 协作流程](#agent 协作流程)
3. [上下文共享机制](#上下文共享机制)
4. [企业部署方案](#企业部署方案)

---

## 路由规则配置

### 路由匹配逻辑

```
用户消息 → 按优先级匹配规则 → 路由到对应 Agent → 执行

优先级：1 > 2 > 3 > 4 > 5
无匹配 → 使用 default Agent
```

### 路由规则示例

```json
{
  "routing": {
    "enabled": true,
    "default": "main",
    "rules": [
      {
        "name": "AI 日报",
        "pattern": "AI 日报 | 新闻 | 资讯",
        "agent": "content",
        "priority": 1
      },
      {
        "name": "多维表格",
        "pattern": "多维表格 | 数据表 |bitable",
        "agent": "finance",
        "priority": 2
      }
    ]
  }
}
```

### 关键词优化建议

| Agent | 推荐关键词 | 说明 |
|-------|-----------|------|
| Dev | 代码、编程、debug、开发、技术、api | 技术相关 |
| Content | 写文章、报告、文案、内容、创作、日报 | 内容创作 |
| Ops | 服务器、监控、部署、运维、日志、告警 | 运维相关 |
| Law | 合同、法律、合规、风险、审核、法务 | 法务相关 |
| Finance | 财务、报表、数据、预算、分析、支出 | 财务相关 |

---

## Agent 协作流程

### AI 内容生产流水线

```
Content Agent（创作） → Main Agent（审核） → 飞书推送
```

**配置示例**：
```json
{
  "workflows": {
    "ai-content-production": {
      "name": "AI 内容生产",
      "steps": [
        {
          "agent": "content",
          "action": "create_content",
          "params": {
            "topic": "${topic}"
          }
        },
        {
          "agent": "main",
          "action": "review_and_publish",
          "params": {
            "content": "${content}"
          }
        }
      ]
    }
  }
}
```

### 项目开发流水线

```
Dev Agent（编码） → Dev Agent（测试） → Ops Agent（部署）
```

### 财务报告流水线

```
Finance Agent（数据收集） → Finance Agent（分析） → Main Agent（汇报）
```

---

## 上下文共享机制

### 文件存储方式

```json
{
  "context": {
    "shared": true,
    "storage": "file",
    "path": "./workspace/shared-context.json"
  }
}
```

### 上下文传递流程

1. Main Agent 接收用户消息
2. 路由到对应 Agent
3. Agent 读取共享上下文
4. 执行任务并更新上下文
5. 返回结果给 Main Agent

---

## 企业部署方案

### 方案 A：6 个独立应用

**适用场景**：
- 企业用户
- 需要权限分离
- 高并发场景

**优点**：
- 权限隔离
- 独立配置
- 性能更好

**缺点**：
- 配置复杂
- 需要 6 个应用

### 方案 B：1 个应用多角色

**适用场景**：
- 个人用户
- 小型团队
- 快速部署

**优点**：
- 配置简单
- 管理方便
- 成本低

**缺点**：
- 权限共用
- 配置集中

---

## 飞书权限配置

### 必需权限

| 权限 | 用途 |
|------|------|
| `im:message` | 发送消息 |
| `im:message:send_as_bot` | 以机器人身份发送 |
| `docs:doc` | 创建和编辑文档 |
| `docs:doc:create` | 创建文档 |
| `bitable:app` | 多维表格应用管理 |

### 可选权限

| 权限 | 用途 |
|------|------|
| `calendar:calendar` | 读取日历 |
| `calendar:event` | 读取日程 |
| `wiki:wiki` | 知识库管理 |

---

## 性能优化建议

### 1. 模型选择

- 简单任务：doubao（快）
- 复杂任务：doubao-pro（准）
- 思考模式：按需开启

### 2. 上下文管理

- 定期清理过期上下文
- 使用摘要压缩
- 项目上下文隔离

### 3. 并发控制

- 限制同时执行的 Agent 数量
- 使用任务队列
- 添加超时机制

---

## 监控和日志

### Gateway 状态检查

```bash
curl http://localhost:8765/status
```

### 日志查看

```bash
tail -f ~/.openclaw/logs/*.log
```

### 性能监控

- 响应时间
- 任务成功率
- Agent 使用频率

---

_参考文档 - 多 Agent 飞书机器人系统_  
**最后更新**：2026-03-16
