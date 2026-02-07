#!/usr/bin/env bash
set -e

sudo apt update -y && sudo apt upgrade -y
sudo apt install -y mariadb-server git

sudo systemctl start mariadb
sudo systemctl enable mariadb

# Secure installation (simplified)
sudo mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED BY 'admin123';"
sudo mysql -u root -padmin123 -e "DELETE FROM mysql.user WHERE User='';"
sudo mysql -u root -padmin123 -e "DROP DATABASE IF EXISTS test;"
sudo mysql -u root -padmin123 -e "FLUSH PRIVILEGES;"

# Create DB and users
mysql -u root -padmin123 <<EOF
CREATE DATABASE accounts;
GRANT ALL PRIVILEGES ON accounts.* TO 'admin'@'localhost' IDENTIFIED BY 'admin123';
GRANT ALL PRIVILEGES ON accounts.* TO 'admin'@'%' IDENTIFIED BY 'admin123';
FLUSH PRIVILEGES;
EOF

sudo systemctl restart mariadb

