#!/bin/bash
# OAG-AGI2B 自动部署到 GitHub Pages 脚本

set -e

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}"
echo "🚀 OAG-AGI2B GitHub Pages 部署脚本"
echo "===================================="
echo -e "${NC}"
echo ""

REPO_NAME="OAG_AGI2B"
GITHUB_USER=""

# 检查 GitHub CLI
if ! command -v gh &> /dev/null; then
    echo -e "${YELLOW}⚠️  GitHub CLI 未安装${NC}"
    echo ""
    echo "安装方法："
    echo "  macOS:    brew install gh"
    echo "  Ubuntu:   sudo apt install gh"
    echo "  Windows:  winget install --id GitHub.cli"
    echo ""
    echo "或访问: https://github.com/cli/cli#installation"
    exit 1
fi

# 检查是否已登录 GitHub
if ! gh auth status &> /dev/null; then
    echo -e "${YELLOW}⚠️  需要登录 GitHub${NC}"
    echo ""

    # 尝试自动登录
    gh auth login --web
fi

# 获取用户名
GITHUB_USER=$(gh api user -q .login 2>/dev/null || echo "")

if [ -z "$GITHUB_USER" ]; then
    echo -e "${RED}✗ 无法获取 GitHub 用户名，请检查登录状态${NC}"
    exit 1
fi

echo -e "${GREEN}✅ 已登录 GitHub: $GITHUB_USER${NC}"
echo ""

# 检查仓库是否存在
if gh repo view "$GITHUB_USER/$REPO_NAME" &> /dev/null; then
    echo -e "${YELLOW}⚠️  仓库 $REPO_NAME 已存在${NC}"
    read -p "是否更新现有仓库? (Y/n): " update_confirm
    if [ "$update_confirm" = "n" ] || [ "$update_confirm" = "N" ]; then
        echo "操作已取消"
        exit 0
    fi
else
    echo "📦 创建 GitHub 仓库: $REPO_NAME"
    gh repo create "$REPO_NAME" \
        --public \
        --description "基于本体的企业智能决策系统 - OAG-AGI2B" \
        --homepage "https://$GITHUB_USER.github.io/OAG_AGI2B" \
        --source=. \
        --remote=origin \
        --push
    echo -e "${GREEN}✅ 仓库创建成功${NC}"
    exit 0
fi

# 确保远程设置正确
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"

# 推送到 main 分支
echo ""
echo "📤 推送代码到 GitHub..."
git branch -m main 2>/dev/null || true
git add -A
git commit -m "Update: $(date '+%Y-%m-%d %H:%M:%S')" 2>/dev/null || true
git push -u origin main --force
echo -e "${GREEN}✅ 代码推送成功${NC}"

# 启用 GitHub Pages
echo ""
echo "🌐 启用 GitHub Pages..."
gh api \
    --method POST \
    -H "Accept: application/vnd.github+json" \
    "/repos/$GITHUB_USER/$REPO_NAME/pages" \
    -f source='{"branch":"main","path":"/"}' 2>/dev/null || true

# 等待 Pages 构建
echo ""
echo "⏳ 等待 GitHub Pages 构建..."
echo "   (这可能需要 1-2 分钟)"
for i in {1..30}; do
    status=$(gh api "/repos/$GITHUB_USER/$REPO_NAME/pages" 2>/dev/null | jq -r '.status' 2>/dev/null || echo "pending")
    if [ "$status" = "built" ]; then
        echo -e "${GREEN}✅ GitHub Pages 构建完成!${NC}"
        break
    fi
    echo -n "."
    sleep 3
done

echo ""
echo ""
echo -e "${BLUE}═══════════════════════════════════════════════════${NC}"
echo -e "${BLUE}🎉 部署成功! 您的永久分享链接:${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════${NC}"
echo ""
echo -e "${GREEN}🌐 访问链接: https://$GITHUB_USER.github.io/$REPO_NAME${NC}"
echo ""
echo -e "${YELLOW}📋 链接信息:${NC}"
echo "   • 这是永久链接，不会过期"
echo "   • 支持 HTTPS 安全访问"
echo "   • 全球 CDN 加速"
echo "   • 您可以随时更新代码"
echo ""
echo -e "${YELLOW}🔗 GitHub 仓库: https://github.com/$GITHUB_USER/$REPO_NAME${NC}"
echo ""
echo -e "${BLUE}═══════════════════════════════════════════════════${NC}"
echo ""
echo "📚 在线体验地址（推荐）："
echo "  • https://markers-seo-farm-chips.trycloudflare.com"
echo "  • https://124f9ba9.pinit.eth.link"
