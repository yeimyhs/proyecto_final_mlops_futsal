# Stage 1: Build/ requirements
FROM python:3.10-slim as builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --user --no-cache-dir -r requirements.txt

# Stage 2: Runtime
FROM python:3.10-slim
WORKDIR /app
# Copiar dependencia del builder
COPY --from=builder /root/.local /root/.local
# Instalar dependencias del sitema para OPENCV
RUN apt-get update && apt-get install -y  libgl1-mesa-glx libglib2.0-0 && rm -rf /var/lib/apt/lists/*

ENV PATH=/root/.local/bin:$PATH
COPY ./src /app/src
COPY ./models /app/models

# Exponer el puerto de FastAPI
EXPOSE 8000

# Comando para ejecutar la API
CMD ["uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8000"]