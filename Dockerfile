# OAG-AGI2B Docker 部署文件
# 使用 Nginx 作为 Web 服务器

FROM nginx:alpine

# 设置维护者信息
LABEL maintainer="OAG-AGI2B Team"
LABEL description="基于本体的企业智能决策系统"
LABEL version="1.0.0"

# 复制项目文件到 Nginx 目录
COPY . /usr/share/nginx/html

# 移除不必要的文件
RUN rm -f /usr/share/nginx/html/deploy.sh \
    /usr/share/nginx/html/deploy-to-github.sh \
    /usr/share/nginx/html/Dockerfile \
    /usr/share/nginx/html/docker-compose.yml \
    /usr/share/nginx/html/README.md 2>/dev/null || true

# 暴露 80 端口
EXPOSE 80

# 健康检查
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost/ || exit 1

# 启动 Nginx
CMD ["nginx", "-g", "daemon off;"]
