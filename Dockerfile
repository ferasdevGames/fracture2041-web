FROM node:24-bookworm-slim
WORKDIR /app
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1 GAME_BIND=127.0.0.1 PORT=10000
RUN apt-get update && apt-get install -y --no-install-recommends python3 ca-certificates && rm -rf /var/lib/apt/lists/*
ADD game.tar.gz /app/
RUN cd Server/photon && npm ci --omit=dev --ignore-scripts --no-audit --no-fund
USER node
EXPOSE 10000
CMD ["python3","Server/server.py"]
