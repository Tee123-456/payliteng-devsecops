# Remediated version: slim base image, non-root user, no exposed
# unnecessary ports, no hardcoded secrets.

FROM python:3.11-slim

WORKDIR /app

COPY app/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app/ .

RUN useradd -m appuser && chown -R appuser:appuser /app
RUN chmod -R 755 /app

USER appuser

EXPOSE 5000

CMD ["python", "app.py"]
