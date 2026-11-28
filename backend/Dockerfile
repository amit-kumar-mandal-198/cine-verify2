FROM python:3.11-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Install Python requirements
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy backend application source
COPY . .

ENV PYTHONUNBUFFERED=1
ENV OLLAMA_BASE_URL="http://ollama:11434"
ENV SLM_MODEL_NAME="hf.co/henery072/CineVerifAI"
ENV CORS_ORIGINS="*"

EXPOSE 8000

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
