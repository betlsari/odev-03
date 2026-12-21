#!/usr/bin/env bash
# Ubuntu 24.04 VM üzerinde:  bash kur.sh https://github.com/KULLANICI/REPO.git
set -euo pipefail
REPO="${1:?Git depo adresini verin}"

# 1 GB RAM'li e2-micro için takas alanı
if [ ! -f /swapfile ]; then
  sudo fallocate -l 1G /swapfile && sudo chmod 600 /swapfile
  sudo mkswap /swapfile && sudo swapon /swapfile
fi

sudo apt-get update
sudo apt-get install -y nginx git unzip composer php-fpm php-cli php-mbstring php-xml php-curl php-zip php-sqlite3

sudo git clone "$REPO" /var/www/odev
sudo chown -R "$USER":www-data /var/www/odev
cd /var/www/odev/laravel

composer install --no-dev --optimize-autoloader
cp .env.example .env
sed -i 's/^APP_ENV=.*/APP_ENV=production/; s/^APP_DEBUG=.*/APP_DEBUG=false/' .env
IP=$(curl -s -H 'Metadata-Flavor: Google' http://metadata.google.internal/computeMetadata/v1/instance/network-interfaces/0/access-configs/0/external-ip)
sed -i "s|^APP_URL=.*|APP_URL=http://$IP|" .env
php artisan key:generate --force
php artisan config:cache
php artisan route:cache
php artisan view:cache

sudo chown -R "$USER":www-data storage bootstrap/cache
sudo chmod -R ug+rwX storage bootstrap/cache

PHPV=$(php -r 'echo PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION;')
sudo tee /etc/nginx/sites-available/odev >/dev/null <<NGINX
server {
    listen 80 default_server;
    root /var/www/odev/laravel/public;
    index index.php;
    location / { try_files \$uri \$uri/ /index.php?\$query_string; }
    location ~ ^/index\.php(/|\$) {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/run/php/php$PHPV-fpm.sock;
    }
    location ~ /\.(?!well-known) { deny all; }
}
NGINX
sudo rm -f /etc/nginx/sites-enabled/default
sudo ln -sf /etc/nginx/sites-available/odev /etc/nginx/sites-enabled/odev
sudo nginx -t
sudo systemctl reload nginx
echo "Hazır: http://$IP"
