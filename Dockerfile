FROM node:22.21.1-alpine3.22 AS builder

WORKDIR /app

COPY document/package*.json ./
COPY document/.npmrc ./

RUN npm install

COPY document/ .

RUN npm run build

FROM joseluisq/static-web-server:2.39.0

COPY --from=builder /app/dist /public

ENV SERVER_PORT=5162

# 暴露端口
EXPOSE 5162

LABEL 原项目地址="https://github.com/ranuts/document"
LABEL 镜像制作者="https://space.bilibili.com/17547201"
LABEL GitHub主页="https://github.com/Firfr/ranuts-document"
LABEL Gitee主页="https://gitee.com/firfe/ranuts-document"

# docker buildx build --platform linux/amd64 -t firfe/ranuts-document:2025.11.12 --load .
# docker buildx build --platform linux/arm64 -t firfe/ranuts-document:2025.11.12-arm64 --load .
