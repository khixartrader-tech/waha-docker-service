# Docker Hub se public essential image use karein (Bina kisi git clone ke)
FROM devwaha/waha-essential:latest

# Render free tier port configuration
ENV PORT=10000
ENV WAHA_DASHBOARD_USERNAME=admin
ENV WAHA_DASHBOARD_PASSWORD=ITS_Secure_Pass_2026!

# Kam RAM par smoothly chalane ke liye NOWEB engine
ENV WHATSAPP_DEFAULT_ENGINE=NOWEB

EXPOSE 10000
