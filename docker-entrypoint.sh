#!/bin/bash
set -e

mkdir -p /var/www/html/database
touch /var/www/html/database/portfolio.db
chown -R www-data:www-data /var/www/html/database
chmod -R 775 /var/www/html/database

# Always update autoload on container startup
echo "Updating Composer autoload..."
composer dump-autoload --optimize

# Create symlink for assets if it doesn't exist
if [ ! -L /var/www/html/public/assets ]; then
    echo "Creating assets symlink..."
    ln -sf /var/www/html/assets /var/www/html/public/assets
fi

# Pass control to CMD
exec "$@"