#!/usr/bin/env bash
set -e

sudo apt update -y && sudo apt upgrade -y
sudo apt install -y memcached libmemcached-tools

sudo systemctl start memcached
sudo systemctl enable memcached

# Configure to listen on all interfaces
sudo sed -i 's/-l 127.0.0.1/-l 0.0.0.0/' /etc/memcached.conf
sudo systemctl restart memcached

