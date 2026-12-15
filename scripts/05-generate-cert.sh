#!/bin/sh
# Generate a self-signed certificate unless one is mounted into /etc/nginx/ssl.
set -e

SSL_DIR=/etc/nginx/ssl
mkdir -p "$SSL_DIR"

if [ -f "$SSL_DIR/nginx.crt" ] && [ -f "$SSL_DIR/nginx.key" ]; then
    echo "05-generate-cert: using existing certificate in $SSL_DIR"
    exit 0
fi

echo "05-generate-cert: generating self-signed certificate"
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout "$SSL_DIR/nginx.key" \
    -out "$SSL_DIR/nginx.crt" \
    -subj "/C=US/ST=State/L=City/O=Organization/CN=localhost"
chmod 600 "$SSL_DIR/nginx.key"
chmod 644 "$SSL_DIR/nginx.crt"
