# Step 1: Build stage using official Node
FROM node:18-alpine AS builder
WORKDIR /app
RUN apk add --no-cache git
RUN git clone https://github.com/devwaha/waha.git .
RUN npm install && npm run build

# Step 2: Production stage
FROM node:18-alpine
WORKDIR /app
COPY --from=builder /app ./
EXPOSE 3000

ENV PORT=3000
ENV WAHA_DASHBOARD_USERNAME=admin
ENV WAHA_DASHBOARD_PASSWORD=ITS_Secure_Pass_2026!

CMD ["npm", "run", "start:prod"]
