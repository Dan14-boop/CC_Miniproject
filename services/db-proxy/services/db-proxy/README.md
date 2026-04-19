# db-proxy

Manages database connection pooling and routes queries from upstream services. Prevents any single service from exhausting the database connection pool.

## Endpoints
| Method | Path | Description |
|---|---|---|
| POST | `/query` | Execute a parameterized query |
| GET | `/health` | Health check |

## Resource Limits
| Limit | CPU | Memory |
|---|---|---|
| Hard limit | 0.50 cores | 512 MB |
| Reservation | 0.25 cores | 256 MB |

## Environment Variables
| Variable | Description |
|---|---|
| `DB_HOST` | Database hostname |
| `DB_PORT` | Database port (default: 5432) |
| `DB_NAME` | Database name |
| `DB_USER` | Database user |
| `DB_PASSWORD` | Database password |
| `MAX_POOL_SIZE` | Max pooled connections (default: 20) |