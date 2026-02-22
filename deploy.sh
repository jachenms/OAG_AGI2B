#!/bin/bash
# OAG-AGI2B 一键部署脚本
# 支持多种部署平台

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}"
echo "╔════════════════════════════════════════════════════════╗"
echo "║          OAG-AGI2B 智能决策系统部署脚本                ║"
echo "║                                                        ║"
echo "║   Ontology-Agent-Graph for Enterprise Intelligence     ║"
echo "╚════════════════════════════════════════════════════════╝"
echo -e "${NC}"
echo ""

# 检查当前目录
if [ ! -f "index.html" ]; then
    echo -e "${RED}✗ 错误：未找到 index.html 文件${NC}"
    echo "请确保在项目根目录运行此脚本"
    exit 1
fi

echo "📦 项目文件检查通过"
echo ""

# 显示部署选项
echo "请选择部署平台："
echo ""
echo "  ${GREEN}1${NC}. GitHub Pages (免费，永久链接)"
echo "  ${GREEN}2${NC}. Vercel (免费，快速部署)"
echo "  ${GREEN}3${NC}. Netlify (免费，拖拽部署)"
echo "  ${GREEN}4${NC}. Cloudflare Pages (免费，CDN加速)"
echo "  ${GREEN}5${NC}. 生成本地部署包"
echo "  ${GREEN}6${NC}. Docker 部署"
echo "  ${GREEN}0${NC}. 退出"
echo ""

read -p "请输入选项 [0-6]: " choice

case $choice in
    1)
        echo -e "${BLUE}🚀 部署到 GitHub Pages...${NC}"
        bash deploy-to-github.sh
        ;;
    2)
        echo -e "${BLUE}🚀 部署到 Vercel...${NC}"
        if ! command -v vercel &> /dev/null; then
            echo "正在安装 Vercel CLI..."
            npm install -g vercel
        fi
        vercel --prod
        ;;
    3)
        echo -e "${BLUE}🚀 部署到 Netlify...${NC}"
        if ! command -v netlify &> /dev/null; then
            echo "正在安装 Netlify CLI..."
            npm install -g netlify-cli
        fi
        netlify deploy --prod --dir=.
        ;;
    4)
        echo -e "${BLUE}🚀 部署到 Cloudflare Pages...${NC}"
        if ! command -v wrangler &> /dev/null; then
            echo "正在安装 Wrangler CLI..."
            npm install -g wrangler
        fi
        wrangler pages publish . --project-name=oag-agi2b
        ;;
    5)
        echo -e "${BLUE}📦 生成本地部署包...${NC}"

        # 创建部署目录
        mkdir -p dist

        # 复制文件
        cp index.html dist/
        cp -r examples dist/ 2>/dev/null || true
        cp -r assets dist/ 2>/dev/null || true

        echo -e "${GREEN}✓ 部署包已生成在 dist/ 目录${NC}"
        echo ""
        echo "部署方式："
        echo "  1. 将 dist/ 目录上传到任何静态托管服务"
        echo "  2. 或使用本地服务器："
        echo "     python3 -m http.server 8080 --directory dist"
        ;;
    6)
        echo -e "${BLUE}🐳 Docker 部署...${NC}"

        # 创建 Dockerfile
        cat > Dockerfile << 'EOF'
FROM nginx:alpine
COPY . /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
EOF

        echo -e "${GREEN}✓ Dockerfile 已创建${NC}"
        echo ""
        echo "运行以下命令："
        echo "  docker build -t oag-agi2b ."
        echo "  docker run -d -p 8080:80 oag-agi2b"
        ;;
    0)
        echo "退出部署"
        exit 0
        ;;
    *)
        echo -e "${RED}✗ 无效选项${NC}"
        exit 1
        ;;
esac

echo ""
echo -e "${GREEN}✓ 部署操作完成${NC}"
echo ""
echo "📚 在线体验地址："
echo "  • https://markers-seo-farm-chips.trycloudflare.com"
echo "  • https://124f9ba9.pinit.eth.link"
echo ""
echo "📖 查看部署文档：docs/deployment.md"
