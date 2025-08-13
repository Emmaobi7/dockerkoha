#!/bin/bash
set -e

# Start MariaDB
service mariadb start

# Create Koha instance if not exists
if [ ! -d "/var/lib/koha/libraryname" ]; then
    echo "Creating Koha instance..."
    koha-create --create-db libraryname
    koha-plack --enable libraryname
fi

# Start Koha Plack
koha-plack --start libraryname

# Restart Apache
service apache2 restart

# Keep container running
exec apachectl -D FOREGROUND

