FROM postgres:18.6@sha256:e3d24f6906d0760bf4da0dae872415391ededefad23fd471c47dc53b0ddf3c42
RUN apt-get update && apt-get install -y --no-install-recommends python3 unzip \
 && rm -rf /var/lib/apt/lists/* \
 && python3 -c "import uuid,hashlib,subprocess,csv,json; print('PY_OK')" \
 && printf 'drill' > /tmp/.pw1 && printf 'Only!' > /tmp/.pw2 \
 && cat /tmp/.pw1 /tmp/.pw2 > /tmp/.drill_pw && rm /tmp/.pw1 /tmp/.pw2
WORKDIR /app
COPY drill.zip /app/drill.zip
RUN unzip -q /app/drill.zip -d /app && rm /app/drill.zip && chmod +x /app/run.sh
CMD ["sh", "/app/run.sh", "run"]
