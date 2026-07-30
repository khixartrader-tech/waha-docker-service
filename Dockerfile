# Stage 1: Build stage using official Node image
FROM node:18-alpine AS builder

WORKDIR /app

# Dependencies jo build ke liye chahiye
RUN apk add --no-cache git python3 make g++ Chromium

# WAHA ka official code clone karein aur dependencies install karein
RUN git clone --depth=1 https://github.com/devwaha/waha.git . && \
    npm install --production

# Stage 2: Final lightweight runner stage
FROM node:18-alpine

WORKDIR /app

# Chromium install karein runner mein aur build stage se files copy karein
RUN apk add --no-cache chromium git
COPY --from=builder /app /app

# Environment variables
ENV PORT=10000
ENV WAHA_DASHBOARD_USERNAME=admin
ENV WAHA_DASHBOARD_PASSWORD=ITS_Secure_Pass_2026!
ENV WHATSAPP_DEFAULT_ENGINE=NOWEB

EXPOSE 10000

CMD ["npm", "run", "start:prod"]
