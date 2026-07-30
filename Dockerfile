# Stage 1: Build stage
FROM node:18-alpine AS builder

WORKDIR /app

# Alpine packages (chromium lowercase mein)
RUN apk add --no-cache git python3 make g++ chromium

# WAHA code clone aur install
RUN git clone --depth=1 https://github.com/devwaha/waha.git . && \
    npm install --production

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

CMD ["npm", "run", "start:prod"]
