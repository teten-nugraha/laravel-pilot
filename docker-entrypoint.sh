#!/bin/bash

# Create storage directories if they don't exist
mkdir -p /var/www/storage/framework/cache/data
mkdir -p /var/www/storage/framework/sessions
mkdir -p /var/www/storage/framework/views
mkdir -p /var/www/storage/logs
mkdir -p /var/www/storage/app/public

# Set permissions
chown -R www-data:www-data /var/www/storage
chmod -R 775 /var/www/storage

# Run storage:link if not already linked
if [ ! -L /var/www/public/storage ]; then
    php artisan storage:link
fi

# Start PHP-FPM
php-fpm
