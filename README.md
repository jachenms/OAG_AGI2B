# OAG-AGI2B 企业本体智能决策系统

<p align="center">
  <img src="assets/logo.svg" alt="OAG-AGI2B Logo" width="120">
</p>

<p align="center">
  <strong>基于本体的智能体群协同决策平台</strong><br>
  <em>Ontology-Agent-Graph for Enterprise Intelligent Decision Making</em>
</p>

<p align="center">
  <a href="https://markers-seo-farm-chips.trycloudflare.com" target="_blank">
    <img src="https://img.shields.io/badge/在线体验-Cloudflare-orange?style=for-the-badge&logo=cloudflare" alt="Cloudflare Demo">
  </a>
  <a href="https://124f9ba9.pinit.eth.link" target="_blank">
    <img src="https://img.shields.io/badge/在线体验-IPFS-blue?style=for-the-badge&logo=ipfs" alt="IPFS Demo">
  </a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-1.0.0-brightgreen.svg" alt="Version">
  <img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License">
  <img src="https://img.shields.io/badge/language-JavaScript-yellow.svg" alt="Language">
  <img src="https://img.shields.io/badge/vis.js-network-lightblue.svg" alt="Vis.js">
</p>

---

## 🌐 在线体验

无需安装，点击以下链接即可立即体验：

| 平台 | 链接 | 状态 |
|------|------|------|
| 🌩️ Cloudflare | [**https://markers-seo-farm-chips.trycloudflare.com**](https://markers-seo-farm-chips.trycloudflare.com) | ✅ 在线 |
| 🌐 IPFS | [**https://124f9ba9.pinit.eth.link**](https://124f9ba9.pinit.eth.link) | ✅ 在线 |

---

## 📖 项目简介

**OAG-AGI2B** (Ontology-Agent-Graph for AGI to Business) 是一款创新的企业级智能决策系统，它将**本体论（Ontology）**、**智能体（Agent）**和**知识图谱（Graph）**技术相结合，为企业提供智能化的决策支持。

### 核心特性

- 🧠 **本体驱动** - 基于领域本体建模，构建企业知识基础设施
- 🤖 **智能体群** - 多智能体协同工作，模拟人类专家决策过程
- 🌐 **知识图谱** - 可视化实体关系，直观展示业务逻辑
- 📊 **数据驱动** - 支持 CSV/Excel 数据导入，自动生成本体
- ⚡ **实时推理** - 基于规则引擎的实时业务逻辑推理
- 🎬 **场景模拟** - 预置多种业务场景，演示智能决策流程

---

## 🚀 快速开始

### 方式一：在线体验（推荐）

直接访问上方提供的在线链接，无需任何安装。

### 方式二：本地部署

```bash
# 克隆仓库
git clone https://github.com/yourusername/OAG_AGI2B.git
cd OAG_AGI2B

# 启动本地服务器
python3 -m http.server 8080

# 访问 http://localhost:8080
```

### 方式三：Docker 部署

```bash
# 构建镜像
docker build -t oag-agi2b .

# 运行容器
docker run -p 8080:80 oag-agi2b
```

---

## 📚 使用指南

### 1. 上传企业数据

<p align="center">
  <img src="assets/screenshot-upload.png" alt="数据上传界面" width="400">
</p>

- 支持格式：CSV、Excel (.xlsx, .xls)
- 拖拽或点击上传
- 系统自动识别实体、属性、关系

### 2. 查看分析结果

系统会自动分析您的数据，识别出：
- **实体类 (Classes)** - 数据中的主要对象类型
- **属性 (Attributes)** - 实体的特征字段
- **关系 (Relations)** - 实体之间的关联
- **业务规则 (Rules)** - 基于数据特征生成的规则

### 3. 生成 OAG 系统

点击"生成 OAG 智能决策系统"按钮，系统将：
- 🌐 构建本体知识图谱
- 🤖 自动生成智能体群
- 📋 创建业务规则库

### 4. 运行场景模拟

<p align="center">
  <img src="assets/screenshot-scenario.png" alt="场景模拟" width="400">
</p>

选择右侧的场景卡片，观看智能体群如何协同解决业务问题：

| 场景 | 描述 | 涉及智能体 |
|------|------|------------|
| 📦 供应链风险应对 | 供应商中断 → 库存调整 → 替代方案 | 库存智能体、供应链智能体 |
| 🔍 质量异常处理 | 异常检测 → 根因分析 → 召回处理 | 质量智能体、生产智能体 |
| 📈 营销智能优化 | 线索下降 → 活动触发 → 转化提升 | 营销智能体、客服智能体 |
| 🔧 设备预测维护 | 异常检测 → 故障预测 → 维修调度 | 维修智能体、调度智能体 |

---

## 🏗️ 系统架构

```
┌─────────────────────────────────────────────────────────────┐
│                    OAG-AGI2B 系统架构                        │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐     │
│  │   数据层     │    │   本体层     │    │   智能体层   │     │
│  │  Data Layer │ → │ Ontology    │ → │  Agent      │     │
│  │             │    │   Layer     │    │   Layer     │     │
│  │ • CSV/Excel │    │ • Classes   │    │ • Inventory │     │
│  │ • Database  │    │ • Relations │    │ • Supply    │     │
│  │ • API       │    │ • Rules     │    │ • Quality   │     │
│  └─────────────┘    └──────┬──────┘    │ • Marketing │     │
│                            │           └──────┬──────┘     │
│                            ↓                  ↓            │
│                     ┌─────────────┐    ┌─────────────┐     │
│                     │  知识图谱    │    │  决策引擎    │     │
│                     │   Graph     │    │   Engine    │     │
│                     │  (Vis.js)   │    │ (Rule-based)│     │
│                     └──────┬──────┘    └──────┬──────┘     │
│                            └────────┬─────────┘            │
│                                     ↓                      │
│                            ┌─────────────┐                 │
│                            │  场景模拟    │                 │
│                            │  Scenarios  │                 │
│                            │             │                 │
│                            │ • Discover  │                 │
│                            │ • Analyze   │                 │
│                            │ • Solve     │                 │
│                            │ • Verify    │                 │
│                            └─────────────┘                 │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 🎯 核心功能详解

### 1. 本体建模 (Ontology Modeling)

系统自动从业务数据中提取：
- **类 (Classes)** - 产品、供应商、仓库等
- **属性 (Properties)** - 名称、数量、位置等
- **关系 (Relations)** - 供应关系、存储关系等
- **规则 (Rules)** - 业务约束和决策逻辑

### 2. 智能体群 (Agent Swarm)

根据数据特征自动生成专业智能体：

```javascript
{
  id: 'inventory',
  name: '库存智能体',
  icon: '📦',
  capabilities: ['库存监控', '补货预测', '仓储优化', '滞销预警'],
  rules: [...]
}
```

### 3. OAG 决策流程

每个业务场景遵循 **DASV** 四阶段模型：

| 阶段 | 英文 | 中文 | 颜色 | 说明 |
|------|------|------|------|------|
| 🔴 | Discover | 发现问题 | 红色 | 实时监控，异常检测 |
| 🟡 | Analyze | 分析问题 | 黄色 | 根因分析，影响评估 |
| 🔵 | Solve | 解决问题 | 青色 | 方案生成，执行决策 |
| 🟢 | Verify | 验证反馈 | 绿色 | 效果验证，持续优化 |

---

## 📁 项目结构

```
OAG_AGI2B/
├── index.html              # 主应用文件
├── README.md               # 项目说明文档
├── LICENSE                 # 开源许可证
├── examples/               # 示例数据
│   └── demo-data.csv       # 演示数据集
├── docs/                   # 详细文档
│   ├── architecture.md     # 架构设计文档
│   ├── api-reference.md    # API 参考
│   └── deployment.md       # 部署指南
└── assets/                 # 静态资源
    ├── logo.svg            # 项目Logo
    └── screenshots/        # 截图
```

---

## 🛠️ 技术栈

- **前端框架**: 原生 HTML5/CSS3/JavaScript (ES6+)
- **图谱可视化**: [Vis.js](https://visjs.org/) Network
- **表格解析**: [SheetJS](https://sheetjs.com/) (xlsx)
- **字体**: [Noto Sans SC](https://fonts.google.com/noto)
- **部署**: 纯静态托管，支持任何 CDN

---

## 📝 示例数据格式

### CSV 格式示例

```csv
产品名称,产品类别,库存数量,安全库存,供应商,仓库位置
iPhone 15,电子产品,50,100,富士康,北京
MacBook Pro,电子产品,80,50,广达,上海
AirPods,配件,200,150,歌尔,深圳
iPad Pro,电子产品,30,60,比亚迪,北京
Apple Watch,穿戴设备,120,80,立讯,上海
```

### Excel 格式示例

支持 `.xlsx` 和 `.xls` 格式，系统会自动识别第一个工作表。

---

## 🎓 应用场景

### 场景1：供应链风险管理

**问题**: 关键供应商突然中断供货

**OAG解决方案**:
1. 🔴 库存智能体检测到安全库存不足
2. 🟡 供应链智能体分析替代供应商
3. 🔵 执行紧急采购 + 跨仓调拨
4. 🟢 验证补货效果，更新库存状态

### 场景2：质量异常处理

**问题**: 生产线检测到批量质量问题

**OAG解决方案**:
1. 🔴 质量智能体检测不良率超标
2. 🟡 追溯生产批次，分析根因
3. 🔵 启动召回流程，安排返工
4. 🟢 验证改善效果，更新控制标准

### 场景3：营销智能优化

**问题**: Q2销售线索下降30%

**OAG解决方案**:
1. 🔴 营销智能体识别转化率下降
2. 🟡 分析漏斗瓶颈和竞品动态
3. 🔵 启动精准营销活动
4. 🟢 跟踪转化效果，优化策略

---

## 🔧 自定义开发

### 添加自定义智能体

```javascript
// 在 generateAgents 函数中添加
agents.push({
  id: 'custom',
  name: '自定义智能体',
  icon: '🎯',
  color: '#ff6b6b',
  desc: '您的自定义功能描述',
  capabilities: ['能力1', '能力2', '能力3'],
  rules: [...]
});
```

### 添加自定义业务规则

```javascript
// 在 generateRules 函数中添加
rules.push({
  name: '自定义规则名称',
  logic: 'IF 条件 THEN 动作',
  condition: '具体条件',
  action: '执行动作'
});
```

### 添加自定义场景

```javascript
// 在 triggerScenario 函数的 scenarios 对象中添加
myScenario: {
  name: '我的场景',
  icon: '🎯',
  agents: [...],
  steps: [
    { phase: 'discover', title: '...', content: '...' },
    { phase: 'analyze', title: '...', content: '...' },
    { phase: 'solve', title: '...', content: '...' },
    { phase: 'verify', title: '...', content: '...' }
  ]
}
```

---

## 📊 性能指标

| 指标 | 数值 | 说明 |
|------|------|------|
| 数据处理能力 | 10,000+ 行 | 单次上传最大行数 |
| 图谱节点渲染 | 500+ 节点 | 流畅可视化上限 |
| 响应时间 | < 1s | 典型分析响应时间 |
| 浏览器兼容 | > 95% | 现代浏览器支持率 |

---

## 🌟 路线图

- [x] 核心本体建模功能
- [x] 智能体自动生成
- [x] 知识图谱可视化
- [x] 四阶段场景模拟
- [ ] 自然语言查询接口
- [ ] 与 LLM 集成（GPT-4/Claude）
- [ ] 实时数据流支持
- [ ] 多租户 SaaS 版本
- [ ] 移动端 App

---

## 🤝 贡献指南

我们欢迎所有形式的贡献！

### 如何贡献

1. **Fork** 本仓库
2. 创建你的 **Feature Branch** (`git checkout -b feature/AmazingFeature`)
3. **Commit** 你的修改 (`git commit -m 'Add some AmazingFeature'`)
4. **Push** 到分支 (`git push origin feature/AmazingFeature`)
5. 创建 **Pull Request**

### 报告问题

如果你发现了 bug 或有功能建议，请通过 [GitHub Issues](https://github.com/yourusername/OAG_AGI2B/issues) 告诉我们。

---

## 📄 许可证

本项目基于 [MIT](LICENSE) 许可证开源。

```
MIT License

Copyright (c) 2024 OAG-AGI2B Contributors

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:
...
```

---

## 🙏 致谢

- [Vis.js](https://visjs.org/) - 优秀的可视化库
- [SheetJS](https://sheetjs.com/) - 强大的表格处理工具
- [Noto Sans SC](https://fonts.google.com/noto) - 开源中文字体
- [Cloudflare](https://www.cloudflare.com/) - 提供免费 CDN 服务

---

## 📞 联系我们

- 📧 Email: contact@oag-agi2b.com
- 💬 Discord: [加入讨论](https://discord.gg/oag-agi2b)
- 🐦 Twitter: [@OAG_AGI2B](https://twitter.com/OAG_AGI2B)
- 🌐 官网: [https://oag-agi2b.com](https://oag-agi2b.com)

---

<p align="center">
  <strong>Made with ❤️ by OAG-AGI2B Team</strong><br>
  <em>Empowering Enterprise Intelligence</em>
</p>

<p align="center">
  <a href="https://markers-seo-farm-chips.trycloudflare.com">🌩️ 在线体验</a> •
  <a href="https://124f9ba9.pinit.eth.link">🌐 IPFS 版本</a> •
  <a href="#top">⬆️ 回到顶部</a>
</p>
