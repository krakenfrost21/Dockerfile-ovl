FROM node:20-bookworm-slim

RUN apt-get update && apt-get install -y \
    ffmpeg \
    git \
    && rm -rf /var/lib/apt/lists/*

# Invalide le cache Docker à chaque nouveau commit du bot, pour recloner la dernière version
ADD https://api.github.com/repos/krakenfrost21/OVL-MD-V2/git/refs/heads/main /tmp/ovl_version.json

RUN git clone https://github.com/krakenfrost21/OVL-MD-V2.git /ovl_bot

WORKDIR /ovl_bot

RUN npm install

EXPOSE 8000

CMD ["npm", "start"]
