FROM python:3.12-slim
WORKDIR /app
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1 GAME_BIND=127.0.0.1 PORT=10000
RUN useradd --create-home --uid 10001 game
ADD game.tar.gz /app/
USER game
EXPOSE 10000
CMD ["python","Server/server.py"]
