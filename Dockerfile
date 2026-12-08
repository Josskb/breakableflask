FROM python:3.12-slim

# Applique les correctifs de sécurité Debian disponibles (openssl, zstd…)
RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY main.py .
RUN useradd --create-home appuser
USER appuser
EXPOSE 4000
CMD ["python", "main.py"]
