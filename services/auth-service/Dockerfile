# Stage 1: Build
FROM python:3.11-alpine AS builder

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

# Stage 2: Production
FROM python:3.11-alpine

WORKDIR /app
COPY --from=builder /install /usr/local
COPY . .

RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser

EXPOSE 5001

HEALTHCHECK --interval=30s --timeout=10s --retries=3 \
  CMD wget -qO- http://localhost:5001/health || exit 1

CMD ["python", "-m", "gunicorn", "--bind", "0.0.0.0:5001", "--workers", "2", "app:app"]