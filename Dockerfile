FROM python:3.12-slim

WORKDIR /app

# Dépendances d'abord (meilleur cache Docker)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY main.py .

# Ne pas tourner en root
RUN useradd --create-home appuser
USER appuser

EXPOSE 4000
CMD ["python", "main.py"]
