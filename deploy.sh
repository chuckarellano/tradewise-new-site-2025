#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 TradeWise Deployment Script"
echo "================================"

sudo apt update && sudo apt upgrade -y
sudo apt install nginx -y
sudo apt install certbot python3-certbot-nginx -y

sudo mkdir -p /var/www/tradewise
sudo chown -R $USER:$USER /var/www/tradewise

cp "$SCRIPT_DIR/index.html" /var/www/tradewise/
cp "$SCRIPT_DIR/logo.png" /var/www/tradewise/

sudo cp "$SCRIPT_DIR/nginx.conf" /etc/nginx/sites-available/tradewise
sudo ln -sf /etc/nginx/sites-available/tradewise /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default

sudo nginx -t
sudo systemctl restart nginx
sudo systemctl enable nginx

sudo certbot --nginx \
  -d tradewise.tech \
  -m carlos@tradewise.dev \
  --agree-tos \
  --non-interactive \
  --redirect

sudo ufw allow 'Nginx Full'
sudo ufw allow OpenSSH
sudo ufw --force enable

echo "✅ Deployment complete!"
echo "Your site is live at: https://tradewise.tech"