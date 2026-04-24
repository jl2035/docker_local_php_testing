#!/bin/bash
set -e

# Initialize MariaDB if needed
if [ ! -d "/var/lib/mysql/mysql" ]; then
    echo "Initializing MariaDB database..."
    mysql_install_db --user=mysql
fi

# Start MariaDB in background
echo "Starting MariaDB..."
service mariadb start

# Wait for MariaDB to be ready
echo "Waiting for MariaDB to be ready..."
for i in {1..30}; do
    if mysqladmin ping -u root --silent 2>/dev/null; then
        echo "MariaDB is ready!"
        break
    fi
    echo "Waiting... ($i/30)"
    sleep 1
done

# Ensure root user can connect via TCP without password
echo "Configuring root user..."
mysql -u root << EOF
ALTER USER 'root'@'localhost' IDENTIFIED BY '';
FLUSH PRIVILEGES;
EOF

echo "Starting Apache..."
exec apache2-foreground
