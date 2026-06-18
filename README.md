# Matrix Messenger

Self-hosted Matrix messaging server with video calls, based on Docker Compose.

## Stack

| Service | Image | Purpose |
|---|---|---|
| **Synapse** | `matrixdotorg/synapse` | Matrix homeserver |
| **Element** | `vectorim/element-web` | Web client |
| **PostgreSQL** | `postgres:16-alpine` | Database |
| **Nginx** | `nginx:alpine` | Reverse proxy + SSL termination |
| **Certbot** | `certbot/certbot` | Automatic SSL (Let's Encrypt) |
| **LiveKit** | `livekit/livekit-server` | WebRTC video/audio calls |
| **LiveKit JWT** | `ghcr.io/element-hq/lk-jwt-service` | LiveKit auth tokens for Element |
| **Coturn** | `coturn/coturn` | TURN server for WebRTC NAT traversal |

## Features

- ✅ Federated Matrix homeserver (Synapse)
- ✅ Element web client with video calls (LiveKit + MSC3401)
- ✅ Automatic SSL certificates via Let's Encrypt
- ✅ TURN server for reliable WebRTC connections
- ✅ Token-based registration (invite-only)

## Quick Start

See [INSTALL.md](INSTALL.md) for the full setup guide.

## Ports

| Port | Service |
|---|---|
| 80 | HTTP (redirects to HTTPS) |
| 443 | HTTPS (Matrix API + Element) |
| 8448 | Matrix federation |
| 3478 | TURN (UDP/TCP) |
| 5349 | TURNS (TLS) |
| 7880-7881 | LiveKit |
| 49152-49200/udp | TURN media relay |
| 50000-50060/udp | LiveKit media |

## Subdomains Required

- `matrix.YOUR_DOMAIN` — Matrix homeserver + Element
- `element.YOUR_DOMAIN` — Element web client (optional separate subdomain)
- `livekit.YOUR_DOMAIN` — LiveKit WebSocket

## License

MIT
