FROM node:18-alpine

WORKDIR /app

# System dependencies for minimal setup
RUN apk add --no-cache git chromium

# Environment variables
ENV PORT=3000
ENV WAHA_DASHBOARD_USERNAME=admin
ENV WAHA_DASHBOARD_PASSWORD=ITS_Secure_Pass_2026!
ENV WHATSAPP_DEFAULT_ENGINE=WEBJS

EXPOSE 3000

# Script to fetch and run dynamically to save build memory
CMD git clone --depth=1 https://github.com/devwaha/waha.git . && \
    npm install --production && \
    npm run start:prod
