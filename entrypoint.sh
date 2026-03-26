#!/bin/sh
set -e

if [ ! -f /var/www/html/wp-config.php ] && [ -f /var/www/html/wp-config-sample.php ]; then
  cp /var/www/html/wp-config-sample.php /var/www/html/wp-config.php

  sed -i "s/database_name_here/${WORDPRESS_DB_NAME:-wordpress}/" /var/www/html/wp-config.php
  sed -i "s/username_here/${WORDPRESS_DB_USER:-wordpress}/" /var/www/html/wp-config.php
  sed -i "s/password_here/${WORDPRESS_DB_PASSWORD:-change-me}/" /var/www/html/wp-config.php
  sed -i "s/localhost/${WORDPRESS_DB_HOST:-db:3306}/" /var/www/html/wp-config.php
fi

exec docker-php-entrypoint "$@"
