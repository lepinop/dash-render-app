# Imagen base ligera
FROM python:3.11-slim

# Carpeta de trabajo
WORKDIR /app

# Copiar archivos
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Exponer puerto
EXPOSE 10000

# Comando de inicio
CMD ["gunicorn", "app:server", "--bind", "0.0.0.0:10000"]