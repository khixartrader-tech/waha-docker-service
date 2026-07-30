# 1. WAHA ka official pre-built image use karein (Build ka load khatam)
FROM devwaha/waha:latest

# Environment variables
ENV PORT=3000
ENV WAHA_DASHBOARD_USERNAME=admin
ENV WAHA_DASHBOARD_PASSWORD=ITS_Secure_Pass_2026!

# 2. WhatsApp engine ko badal kar 'NOWEB' ya 'WHATSAPP_WEB' karlein jo kam RAM leta hai
ENV WHATSAPP_DEFAULT_ENGINE=NOWEB

EXPOSE 3000
