FROM ghcr.io/pterodactyl/yolks:java_17

USER root
RUN apt-get update && apt-get install -y \
    libxrender1 \
    libxtst6 \
    libxi6 \
    fontconfig \
    libfreetype6 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

USER container
