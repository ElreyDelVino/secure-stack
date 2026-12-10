#!/usr/bin/env bash
# Cortafuegos UFW: todo cerrado salvo los puertos de los servicios
set -euo pipefail
ufw default deny incoming
ufw default allow outgoing
ufw allow 22/tcp            # SSH / SFTP (antes de activar, para no cortarnos)
ufw allow 80/tcp            # HTTP (solo redirige a HTTPS)
ufw allow 443/tcp           # HTTPS
ufw allow 20:21/tcp         # FTPS control (21) y datos en modo activo (20)
ufw allow 40000:40100/tcp   # FTPS datos en modo pasivo
ufw --force enable
ufw status verbose