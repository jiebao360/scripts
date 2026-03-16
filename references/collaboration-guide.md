# 🤝 多 Agent 协作指南

> 多 Agent 飞书机器人系统的协作流程说明

**版本**：v1.0.0  
**更新时间**：2026-03-16

---

## 🎯 协作场景

### 场景 1：产品发布

```
1. Content Agent 撰写产品文案
   ↓
2. Law Agent 审查文案合规性
   ↓
3. Finance Agent 核算成本
   ↓
4. Main Agent 协调发布
```

**使用示例**：
```
用户：准备发布新产品

Main Agent：
✅ 已协调 Content Agent 撰写文案
✅ 已协调 Law Agent 审查合规
✅ 已协调 Finance Agent 核算成本
```

---

### 场景 2：项目开发

```
1. Dev Agent 编写代码
   ↓
2. Dev Agent 代码测试
   ↓
3. Ops Agent 部署上线
   ↓
4. Main Agent 跟踪进度
```

---

### 场景 3：财务报告

```
1. Finance Agent 收集数据
   ↓
2. Finance Agent 分析数据
   ↓
3. Content Agent 撰写报告
   ↓
4. Main Agent 发送报告
```

---

## 🔄 协作机制

### 任务分配

Main Agent 负责任务分配和协调：

```json
{
  "task": "产品发布",
  "agents": [
    {"name": "content", "action": "撰写文案"},
    {"name": "law", "action": "审查合规"},
    {"name": "finance", "action": "核算成本"}
  ]
}
```

### 结果汇总

各 Agent 完成工作后，将结果返回给 Main Agent 汇总。

---

## 📋 最佳实践

### 1. 明确任务目标

在分配任务前，明确：
- 任务目标是什么？
- 需要哪些 Agent 参与？
- 期望的交付物是什么？

### 2. 合理分配任务

根据 Agent 职责分配：
- Content Agent：文案、报告
- Law Agent：合规审查
- Finance Agent：财务分析
- Dev Agent：技术开发
- Ops Agent：运维部署

### 3. 跟踪进度

Main Agent 负责跟踪各 Agent 进度，确保任务按时完成。

---

**最后更新**：2026-03-16
