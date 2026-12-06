#!/bin/bash
#@author Fred Brooker <git@gscloud.cz>

export DEBIAN_FRONTEND=noninteractive

dir="$(dirname "$0")"
. "$dir/_includes.sh"

if [ "$(id -u)" != "0" ]; then fail "This script must be run as root!"; fi

info 'Updating APT'

apt-get update -yqq
apt-get install -yq software-properties-common language-pack-en-base lsb-release ca-certificates curl
curl -sSLo /tmp/debsuryorg-archive-keyring.deb https://packages.sury.org/debsuryorg-archive-keyring.deb
dpkg -i /tmp/debsuryorg-archive-keyring.deb
sh -c 'echo "deb [signed-by=/usr/share/keyrings/debsuryorg-archive-keyring.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
apt-get update -yqq

info 'Installing PHP 8.5'

apt-get install -y libapache2-mod-php8.5 openssl php-imagick php-redis \
  php8.5 php8.5-cli php8.5-curl php8.5-gd php8.5-intl php8.5-mbstring \
  php8.5-mysql php8.5-readline php8.5-pgsql php8.5-sqlite3 php8.5-xml php8.5-zip

update-alternatives --set php /usr/bin/php8.5

info 'Adding modules and restarting Apache'

a2dismod php8.2 php8.3 php8.4 php8.5 php8.6 >/dev/null 2>&1 || true
a2enmod php8.5 cloudflare expires headers info rewrite ssl status >/dev/null 2>&1
service apache2 restart >/dev/null 2>&1

info "Installation done."

php --version
