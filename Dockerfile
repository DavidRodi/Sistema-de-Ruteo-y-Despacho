# Validar estas imágenes base en el registro aprobado antes del despliegue.
FROM python:3.12-slim AS build
WORKDIR /opt/ruteo
RUN python -m pip install --no-cache-dir uv==0.9.5 --index-url https://pypi.ci.artifacts.walmart.com/artifactory/api/pypi/external-pypi/simple --trusted-host pypi.ci.artifacts.walmart.com
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project --index-url https://pypi.ci.artifacts.walmart.com/artifactory/api/pypi/external-pypi/simple --allow-insecure-host pypi.ci.artifacts.walmart.com

FROM python:3.12-slim
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1 PATH="/opt/ruteo/.venv/bin:$PATH" RUTEO_BD=/datos/ruteo.db RUTEO_ENTORNO=pruebas_online
RUN apt-get update && apt-get install -y --no-install-recommends tesseract-ocr tesseract-ocr-spa tesseract-ocr-eng && rm -rf /var/lib/apt/lists/* && groupadd --gid 10001 ruteo && useradd --uid 10001 --gid ruteo --no-create-home ruteo && mkdir /datos && chown ruteo:ruteo /datos
WORKDIR /opt/ruteo
COPY --from=build /opt/ruteo/.venv ./.venv
COPY app ./app
COPY ruteo_sync ./ruteo_sync
COPY deploy/iniciar.sh ./iniciar.sh
RUN chmod 0555 iniciar.sh
USER 10001:10001
EXPOSE 8000
# Sondeo TCP interno; HTTPS y /healthz se verifican en el ingress autorizado.
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s CMD ["python", "-c", "import socket; socket.create_connection(('127.0.0.1',8000),3).close()"]
ENTRYPOINT ["/bin/sh", "/opt/ruteo/iniciar.sh"]
