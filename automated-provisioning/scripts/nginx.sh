#!/usr/bin/env bash
set -e

sudo apt update -y && sudo apt upgrade -y
sudo apt install -y nginx

# Configure Nginx reverse proxy to Tomcat
cat <<EOF | sudo tee /etc/nginx/sites-available/vproapp
upstream vproapp {
    server tomcat:8080;
}

server {
    listen 80;
    location / {
        proxy_pass http://vproapp;
    }
}
EOF

sudo rm -f /etc/nginx/sites-enabled/default
sudo ln -s /etc/nginx/sites-available/vproapp /etc/nginx/sites-enabled/vproapp

sudo systemctl restart nginx

