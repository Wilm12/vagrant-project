#!/usr/bin/env bash
set -e

sudo apt update -y && sudo apt upgrade -y
sudo apt install -y wget curl gnupg apt-transport-https erlang rabbitmq-server

sudo systemctl enable rabbitmq-server
sudo systemctl start rabbitmq-server

# Allow non-local connections
echo "loopback_users.guest = false" | sudo tee /etc/rabbitmq/rabbitmq.conf
sudo systemctl restart rabbitmq-server

# Create user
sudo rabbitmqctl add_user test test
sudo rabbitmqctl set_user_tags test administrator
sudo rabbitmqctl set_permissions -p / test ".*" ".*" ".*"

