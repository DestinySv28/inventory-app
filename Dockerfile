# Usa una imagen base de Python delgada para un tamaño de imagen más pequeño.
FROM python:3.9-slim-buster

# Establece el directorio de trabajo dentro del contenedor.
WORKDIR /app

# Establece variables de entorno para Python.
# PYTHONDONTWRITEBYTECODE: Evita que Python escriba archivos .pyc.
# PYTHONUNBUFFERED: Asegura que la salida de la aplicación se envíe directamente a la terminal.
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# Copia el archivo de dependencias primero para aprovechar el almacenamiento en caché de capas de Docker.
# Esta capa solo se reconstruirá si requirements.txt cambia.
COPY requirements.txt .

# Instala las dependencias de Python sin guardar en caché para reducir el tamaño de la imagen.
RUN pip install --no-cache-dir -r requirements.txt

# Copia el resto del código de la aplicación al directorio de trabajo.
COPY . .

# Expone el puerto 8080 para que el contenedor pueda recibir tráfico en ese puerto.
EXPOSE 8080

# Comando para ejecutar la aplicación usando Gunicorn.
# --bind 0.0.0.0:8080: Escucha en todas las interfaces de red en el puerto 8080.
# app:app: Busca el objeto 'app' en el archivo 'app.py'.
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "app:app"]