# Usa la imagen oficial de Python como imagen base
FROM python:3.14-alpine
# Establece el directorio de trabajo en /app
WORKDIR /app
# Copia el archivo requirements.txt al contenedor
COPY requirements.txt .
# Instala las dependencias del archivo requirements.txt
RUN pip install --no-cache-dir -r requirements.txt
# Copia el código de la aplicación al contenedor
COPY calculadora.py .
# Eliminar carpetas innecesarias dentro del contenedor (como el entorno virtual)
RUN rm -rf .venv
# Establece el comando por defecto para ejecutar la aplicación
CMD ["python", "calculadora.py"]