FROM node:24 AS builder

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm run build

FROM node:24-alpine AS run

WORKDIR /app

COPY package*.json ./

COPY --from=builder /app/dist ./dist

RUN npm install --only=production


CMD ["node", "dist/main"]