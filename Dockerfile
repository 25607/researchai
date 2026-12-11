FROM python:3.12-slim-bookworm

WORKDIR /app

RUN apt-get update && apt-get install -y \
    fonts-noto-core \
    libpango-1.0-0 \
    libpangoft2-1.0-0 \
    libharfbuzz-subset0 \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

ENV GRADIO_SERVER_NAME=0.0.0.0

CMD ["sh", "-c", "GRADIO_SERVER_PORT=${PORT:-10000} python app.py"]
