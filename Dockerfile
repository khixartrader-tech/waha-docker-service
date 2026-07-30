# Sahi official image name use karein
FROM devwaha/waha-essential:latest

# Environment variables
ENV PORT=10000
ENV WAHA_DASHBOARD_USERNAME=admin
ENV WAHA_DASHBOARD_PASSWORD=ITS_Secure_Pass_2026!
ENV WHATSAPP_DEFAULT_ENGINE=NOWEB

EXPOSE 10000
