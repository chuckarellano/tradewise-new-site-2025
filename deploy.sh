#!/bin/bash

echo "🚀 TradeWise Deployment Script"
echo "================================"

sudo apt update && sudo apt upgrade -y
sudo apt install nginx -y

sudo mkdir -p /var/www/tradewise
sudo chown -R $USER:$USER /var/www/tradewise

cp index.html /var/www/tradewise/

sudo cp nginx.conf /etc/nginx/sites-available/tradewise
sudo ln -sf /etc/nginx/sites-available/tradewise /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default

sudo nginx -t
sudo systemctl restart nginx
sudo systemctl enable nginx

sudo ufw allow 'Nginx Full'
sudo ufw allow OpenSSH
sudo ufw --force enable

echo "✅ Deployment complete!"
echo "Your site is live at: http://$(curl -s ifconfig.me)"