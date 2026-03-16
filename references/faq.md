# ❓ 常见问题 FAQ

> 多 Agent 飞书机器人系统常见问题解答

**版本**：v1.0.0  
**更新时间**：2026-03-16

---

## 🔧 安装配置

### Q1: 安装失败？

**原因**：
1. 网络连接问题
2. 权限不足
3. 磁盘空间不足

**解决方案**：
```bash
# 1. 检查网络
ping github.com

# 2. 检查权限
ls -la ~/.openclaw/workspace/skills/

# 3. 检查磁盘空间
df -h
```

### Q2: 飞书授权失败？

**解决方案**：
1. 检查飞书应用配置
2. 确认权限已开通
3. 重新授权飞书

### Q3: Gateway 重启失败？

**解决方案**：
```bash
# 手动重启
openclaw gateway restart

# 查看日志
tail -f ~/.openclaw/logs/*.log
```

---

## 🔄 路由问题

### Q4: 路由不生效？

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

### Q5: 消息不回复？

**原因**：
1. 事件订阅未配置
2. Request URL 错误
3. 权限未开通

**解决方案**：
1. 检查事件订阅配置
2. 验证 Request URL 可访问
3. 确认权限已开通

---

## 🤝 Agent 协作

### Q6: Agent 配置冲突？

**解决方案**：
1. 每个 Agent 使用独立应用
2. App ID 不要重复
3. 技能配置分离

### Q7: 如何添加新 Agent？

**解决方案**：
1. 在 `config.json` 中添加新 Agent 配置
2. 在 `agents/` 目录创建配置文件
3. 更新路由规则

---

## 📞 获取帮助

### 官方资源

| 资源 | 链接 |
|------|------|
| OpenClaw 文档 | https://docs.openclaw.ai |
| 飞书开放平台 | https://open.feishu.cn |
| Clawhub | https://clawhub.ai/ |
| GitHub | https://github.com/openclaw/feishu-multi-agent-skill |

### 社区支持

- OpenClaw 飞书社区
- GitHub Issues
- Clawhub 技能讨论区

---

**最后更新**：2026-03-16
