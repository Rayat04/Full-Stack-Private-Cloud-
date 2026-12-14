#!/usr/bin/env bash
# Automated Rocky Linux 9 LAMP + Nextcloud Setup Script
# Run as root or with sudo on a fresh Rocky Linux 9 VM

set -euo pipefail

DB_NAME="nextcloud"
DB_USER="nextcloud"
DB_PASS="ChangeMeStrongPassword!"

echo "[1/6] Installing Apache, MariaDB, and utilities..."
dnf install -y epel-release
dnf install -y httpd mariadb-server wget unzip tar bzip2

echo "[2/6] Enabling PHP 8.2 and installing required extensions..."
dnf module reset php -y
dnf module enable php:8.2 -y
dnf install -y php php-cli php-mysqlnd php-gd php-xml php-mbstring php-zip php-intl php-json php-opcache php-pecl-apcu

echo "[3/6] Starting Apache & MariaDB..."
systemctl enable --now httpd mariadb

echo "[4/6] Creating Nextcloud database and user..."
mysql -u root <<EOF
CREATE DATABASE IF NOT EXISTS ${DB_NAME};
CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASS}';
GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'localhost';
FLUSH PRIVILEGES;
EOF

echo "[5/6] Downloading and deploying Nextcloud..."
cd /tmp
wget -q https://download.nextcloud.com/server/releases/latest.tar.bz2
tar -xjf latest.tar.bz2 -C /var/www/html/
chown -R apache:apache /var/www/html/nextcloud
chmod -R 755 /var/www/html/nextcloud
mkdir -p /var/www/html/nextcloud/data
chown -R apache:apache /var/www/html/nextcloud/data

echo "[6/6] Configuring firewalld for HTTP/HTTPS..."
firewall-cmd --permanent --add-service=http
firewall-cmd --permanent --add-service=https
firewall-cmd --reload

echo "Done! Open http://<YOUR_VM_IP>/nextcloud in your browser to finish setup."
