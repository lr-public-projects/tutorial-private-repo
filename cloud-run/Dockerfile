FROM python:3.12-slim

WORKDIR /app

# Instala deps do sistema que são comuns (melhora cache)
RUN apt-get update && apt-get install -y --no-install-recommends build-essential && rm -rf /var/lib/apt/lists/*

# Copia wheelhouse gerado pelo Cloud Build (com o pacote privado)
COPY wheelhouse /wheelhouse

# Instala primeiro o pacote privado offline
RUN pip install --no-cache-dir --find-links=/wheelhouse shared-library-repo==0.1.0

# Instala deps públicas
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r /app/requirements.txt

# Copia o app
COPY ./app /app

EXPOSE 8080
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8080"]
