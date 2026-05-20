# 1. 基础镜像
FROM python:3.10-slim AS base

# 2. 非交互模式
ENV DEBIAN_FRONTEND=noninteractive

# 3. 工作目录
WORKDIR /app

# 4. 复制项目
COPY . /app/

# 5. 安装系统依赖
RUN apt-get update && apt-get install -y --no-install-recommends \
    git bash curl python3-pip python3-venv ca-certificates libc6-dev \
    && rm -rf /var/lib/apt/lists/*

# 6. 安装 uv
RUN curl -LsSf https://astral.sh/uv/install.sh | sh
ENV PATH="/root/.local/bin:$PATH"
RUN uv --version

# 7. 安装 Node.js
RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
    apt-get install -y nodejs

# 8. 前端安装依赖
WORKDIR /app/web
RUN chmod -R 755 . && npm install --legacy-peer-deps

# 9. 【关键修复】先删除已存在的 venv，避免脚本交互询问
WORKDIR /app
RUN rm -rf .venv && \
    bash scripts/setup-env.sh wav2lip

# 10. 端口
EXPOSE 8010 3000

# 11. 启动
CMD ["bash", "scripts/start-all.sh", "config/config_wav2lip.yaml"]