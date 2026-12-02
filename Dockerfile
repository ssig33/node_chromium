FROM node:26-trixie

RUN apt-get update \
  && apt-get install -y chromium chromium-driver fonts-vlgothic \
  && rm -rf /var/lib/apt/lists/*
