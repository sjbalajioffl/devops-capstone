FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

RUN groupadd -g 10001 appgroup && \
    useradd -u 10001 -g appgroup -m appuser && \
    mkdir -p /data && \
    chown appuser:appgroup /data

COPY app.py .

USER appuser

EXPOSE 5000

CMD ["python", "app.py"]
