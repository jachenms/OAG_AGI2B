# OAG-AGI2B 快速开始指南

## 🚀 5分钟快速上手

### 在线体验（无需安装）

直接访问以下链接立即体验：

| 平台 | 链接 |
|------|------|
| 🌩️ Cloudflare | [https://markers-seo-farm-chips.trycloudflare.com](https://markers-seo-farm-chips.trycloudflare.com) |
| 🌐 IPFS | [https://124f9ba9.pinit.eth.link](https://124f9ba9.pinit.eth.link) |

---

## 📦 本地部署

### 方式1：Python（最简单）

```bash
cd OAG_AGI2B
python3 -m http.server 8080
```

访问 http://localhost:8080

### 方式2：Node.js

```bash
cd OAG_AGI2B
npx http-server -p 8080
```

### 方式3：Docker

```bash
cd OAG_AGI2B
docker-compose up -d
```

访问 http://localhost:8080

---

## 🎯 使用流程

### 1. 上传数据

- 点击上传区域或拖拽文件
- 支持 CSV 和 Excel 格式
- 使用 `examples/demo-data.csv` 测试

### 2. 查看分析

系统自动识别：
- 🔍 实体类
- 📋 属性
- 🔗 关系
- ⚡ 业务规则

### 3. 生成 OAG 系统

点击 **"生成 OAG 智能决策系统"** 按钮

### 4. 运行场景模拟

选择右侧场景：
- 📦 供应链风险应对
- 🔍 质量异常处理
- 📈 营销智能优化
- 🔧 设备预测维护

---

## 🌐 部署到生产环境

### 一键部署到 GitHub Pages

```bash
cd OAG_AGI2B
bash deploy-to-github.sh
```

### 其他平台

```bash
# 查看所有部署选项
bash deploy.sh
```

---

## 📚 更多文档

- [完整文档](README.md)
- [架构设计](docs/architecture.md)
- [部署指南](docs/deployment.md)
- [API 参考](docs/api-reference.md)

---

## 💡 示例数据格式

```csv
产品名称,产品类别,库存数量,安全库存,供应商,仓库位置
iPhone 15,电子产品,50,100,富士康,北京
MacBook Pro,电子产品,80,50,广达,上海
```

更多示例数据见 `examples/demo-data.csv`

---

## 🆘 常见问题

**Q: 上传文件后没有反应？**
A: 请检查文件格式是否为 CSV 或 Excel，并确保文件编码为 UTF-8。

**Q: 图谱显示不正常？**
A: 请使用 Chrome、Firefox 或 Edge 等现代浏览器。

**Q: 如何自定义智能体？**
A: 参考 `docs/api-reference.md` 中的扩展开发章节。

---

## 📞 获取帮助

- 📧 Email: contact@oag-agi2b.com
- 🐛 Issues: [GitHub Issues](https://github.com/yourusername/OAG_AGI2B/issues)

祝您使用愉快！
