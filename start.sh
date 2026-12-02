#!/bin/bash
set -e

echo "Starting 3X-UI + Nginx..."

# Cloady / Railway معمولاً PORT رو می‌دن
export NGINX_PORT=${PORT:-3000}

cd /usr/local/x-ui

echo "Applying 3x-ui settings (port 2053, base path /managepanel/)..."
./x-ui setting -port 2053 -webBasePath /managepanel/ || true

echo "Generating nginx.conf (listen on ${NGINX_PORT})..."
envsubst '${NGINX_PORT}' < /etc/nginx/nginx.conf.template > /etc/nginx/nginx.conf

echo "Starting 3x-ui..."
./x-ui &

sleep 3

echo "Starting Nginx on port ${NGINX_PORT}..."
nginx -t
exec nginx -g "daemon off;"
