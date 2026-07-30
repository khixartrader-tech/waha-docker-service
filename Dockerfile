# Stage 1: Build stage
FROM node:18-alpine AS builder

WORKDIR /app

# Alpine packages jo build ke liye chahiye
RUN apk add --no-cache git python3 make g++ chromium

# Git clone ke bajaye direct NPM se package install karein
RUN npm init -y && \
    npm install @devwaha/waha --production || npm install waha-essential --production || npm install waha --production

# Stage 2: Final runner stage
FROM node:18-alpine

WORKDIR /app

RUN apk add --no-cache chromium git
COPY --from=builder /app /app

# Environment variables
ENV PORT=10000
ENV WAHA_DASHBOARD_USERNAME=admin
ENV WAHA_DASHBOARD_PASSWORD=ITS_Secure_Pass_2026!
ENV WHATSAPP_DEFAULT_ENGINE=NOWEB

EXPOSE 10000

# Agar module global/local install hai toh usko start karne ki command
CMD ["npx", "waha", "start:prod"]
