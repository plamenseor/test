FROM node:20-bullseye

WORKDIR /app

# Копируем всё
COPY . .

# Включаем pnpm
RUN corepack enable

# ВАЖНО: без --prod
RUN pnpm install

# СБОРКА UI (ключевой шаг!)
RUN pnpm ui:build

# Фикс Telegram / Railway (IPv4)
ENV NODE_OPTIONS=--dns-result-order=ipv4first

# Railway сам пробрасывает PORT
EXPOSE 8080

CMD ["pnpm", "start"]
