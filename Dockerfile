# 1. Imagen base oficial reducida
FROM python:3.11-slim AS base

# Variables de entorno para Python en contenedores
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# 2. Capa de dependencias (Aprovecha la caché de capas)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 3. Capa de código fuente de la aplicación
COPY app ./app

# 4. Seguridad: Usuario sin privilegios de administrador
RUN useradd -m appuser && chown -R appuser:appuser /app
USER appuser

EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]