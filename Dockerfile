FROM node:18-alpine

# WAHA ke liye zaroori dependencies install karein
RUN apk add --no-cache git chromium

WORKDIR /app

# 1. Bhaari kaam BUILD phase mein hi karlein
RUN git clone --depth=1 https://github.com/devwaha/waha.git .
RUN npm install --production

# Environment variables
ENV PORT=3000
ENV WAHA_DASHBOARD_USERNAME=admin
ENV WAHA_DASHBOARD_PASSWORD=ITS_Secure_Pass_2026!
ENV WHATSAPP_DEFAULT_ENGINE=WEBJS

EXPOSE 3000

# 2. CMD ko bilkul light rakhein taake server foran start ho
CMD ["npm", "run", "start:prod"]
