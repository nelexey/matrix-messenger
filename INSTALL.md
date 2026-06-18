# Installation Guide

## Prerequisites

- Ubuntu 22.04+ server
- Docker + Docker Compose plugin installed
- A domain name with DNS access
- Ports 80, 443, 8448, 3478, 5349, 7880-7881 open in firewall

## 1. Install Docker

```bash
curl -fsSL https://get.docker.com | sh
```

## 2. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/matrix-messenger.git
cd matrix-messenger
```

## 3. Configure DNS

Point the following subdomains to your server's public IP:

```
matrix.YOUR_DOMAIN  →  YOUR_SERVER_IP
element.YOUR_DOMAIN →  YOUR_SERVER_IP
livekit.YOUR_DOMAIN →  YOUR_SERVER_IP
YOUR_DOMAIN         →  YOUR_SERVER_IP
```

## 4. Set environment variables

```bash
cp .env.example .env
nano .env
```

Fill in all values. Generate secrets with:

```bash
openssl rand -hex 32
```

## 5. Configure your domain in config files

Replace `YOUR_DOMAIN` in the following files:

```bash
# Synapse
nano synapse/homeserver.yaml

# Nginx
nano nginx/matrix.conf

# Coturn
nano coturn/turnserver.conf

# LiveKit
nano livekit/config.yaml   # set node_ip to your server's public IP

# Element
nano element/config.json
```

## 6. Obtain SSL certificates

Start Nginx in HTTP-only mode first:

```bash
# Use the temporary nginx config for initial cert issuance
cp nginx/temp.conf nginx/matrix.conf.bak
# Start only nginx and certbot
docker compose up -d nginx certbot
```

Request certificates:

```bash
docker compose run --rm certbot certonly \
  --webroot \
  --webroot-path=/var/www/certbot \
  -d matrix.YOUR_DOMAIN \
  -d element.YOUR_DOMAIN \
  -d livekit.YOUR_DOMAIN \
  -d YOUR_DOMAIN \
  --email your@email.com \
  --agree-tos \
  --no-eff-email
```

Then restore the full nginx config and start everything:

```bash
# Restore full nginx config
cp nginx/matrix.conf.bak nginx/matrix.conf
docker compose up -d
```

## 7. Initialize Synapse

Generate the signing key:

```bash
docker compose run --rm synapse generate
```

## 8. Start all services

```bash
docker compose up -d
```

Check status:

```bash
docker compose ps
docker compose logs -f synapse
```

## 9. Create admin user

```bash
docker compose exec synapse register_new_matrix_user \
  -c /data/homeserver.yaml \
  -u admin \
  -p YOUR_ADMIN_PASSWORD \
  --admin \
  http://localhost:8008
```

## 10. Generate registration tokens (invite-only mode)

```bash
curl -X POST \
  -H "Authorization: Bearer YOUR_ADMIN_ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"uses_allowed": 10}' \
  https://matrix.YOUR_DOMAIN/_synapse/admin/v1/registration_tokens/new
```

## Updating

```bash
docker compose pull
docker compose up -d
```

## Cleanup

```bash
bash cleanup.sh
```
