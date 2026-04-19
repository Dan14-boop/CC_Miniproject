# auth-service

Handles JWT issuance and token validation as an isolated microservice.

## Endpoints
| Method | Path | Description |
|---|---|---|
| POST | `/auth/login` | Validate credentials, return JWT |
| POST | `/auth/verify` | Verify and decode a JWT |
| GET | `/health` | Health check |

## Resource Limits
| Limit | CPU | Memory |
|---|---|---|
| Hard limit | 0.25 cores | 256 MB |
| Reservation | 0.10 cores | 128 MB |

## Environment Variables
| Variable | Description |
|---|---|
| `JWT_SECRET` | Key used to sign and verify tokens |
| `TOKEN_EXPIRY` | Token TTL in seconds (default: 3600) |