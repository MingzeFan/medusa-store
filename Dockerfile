# ---------- 构建阶段 ----------
FROM node:20-alpine AS builder
WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build

# ---------- 运行阶段 ----------
FROM node:20-alpine
WORKDIR /app
ENV NODE_ENV=production

# Medusa v2 生产构建产物在 .medusa/server，需要在该目录安装生产依赖
COPY --from=builder /app/.medusa/server ./
RUN npm install --omit=dev

EXPOSE 9000
CMD ["npm", "run", "start"]
