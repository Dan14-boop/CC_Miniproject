# web-app

Frontend web application. Uses a multi-stage Dockerfile to cut image size from ~890 MB down to ~22 MB.

## Resource Limits
| Limit | CPU | Memory |
|---|---|---|
| Hard limit | 0.50 cores | 512 MB |
| Reservation | 0.25 cores | 256 MB |

## Environment Variables
| Variable | Description |
|---|---|
| `AUTH_SERVICE_URL` | Internal URL for the auth microservice |
| `DB_PROXY_URL` | Internal URL for the database proxy |
| `CACHE_URL` | Internal Redis URL |

## Build
```bash
docker build -t myapp-web:latest .
```