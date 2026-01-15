#!/bin/bash

# OAS Docker Configuration Script
# This script updates the config.php with Docker environment variables

CONFIG_FILE="/var/www/html/config/config.php"

echo "==================================="
echo "OAS Docker Configuration"
echo "==================================="

# Wait for MySQL to be ready
echo "Waiting for MySQL to be ready..."
for i in {1..30}; do
    if nc -z mysql 3306 2>/dev/null; then
        echo "✓ MySQL is ready!"
        break
    fi
    echo "  Attempt $i/30: Waiting for MySQL..."
    sleep 1
done

# Check if config.php exists and update it
if [ -f "$CONFIG_FILE" ]; then
    echo "Updating $CONFIG_FILE with Docker environment variables..."
    
    # Backup original
    cp "$CONFIG_FILE" "${CONFIG_FILE}.bak"
    
    # Update database credentials
    sed -i "s/define('DATABASE_USERNAME', '[^']*')/define('DATABASE_USERNAME', 'oas_user')/g" "$CONFIG_FILE"
    sed -i "s/define('DATABASE_PASSWORD', '[^']*')/define('DATABASE_PASSWORD', 'oas_password')/g" "$CONFIG_FILE"
    sed -i "s/define('DATABASE_PORT', '[^']*')/define('DATABASE_PORT', '3306')/g" "$CONFIG_FILE"
    
    # Update email settings if provided
    if [ ! -z "$SYSTEM_EMAIL_USERNAME" ] && [ "$SYSTEM_EMAIL_USERNAME" != "ENTER YOUR SYSTEM EMAIL" ]; then
        sed -i "s|define('SYSTEM_EMAIL_USERNAME', '[^']*')|define('SYSTEM_EMAIL_USERNAME', '$SYSTEM_EMAIL_USERNAME')|g" "$CONFIG_FILE"
    fi
    
    if [ ! -z "$SYSTEM_EMAIL_PASSWORD" ] && [ "$SYSTEM_EMAIL_PASSWORD" != "ENTER YOUR SYSTEM EMAIL PASSWORD" ]; then
        sed -i "s|define('SYSTEM_EMAIL_PASSWORD', '[^']*')|define('SYSTEM_EMAIL_PASSWORD', '$SYSTEM_EMAIL_PASSWORD')|g" "$CONFIG_FILE"
    fi
    
    echo "✓ Configuration updated!"
    echo ""
    echo "Database Configuration:"
    echo "  Host: mysql"
    echo "  Database: oas"
    echo "  User: oas_user"
    echo "  Port: 3306"
else
    echo "✗ Error: config.php not found at $CONFIG_FILE"
    exit 1
fi

echo ""
echo "==================================="
echo "Setup Complete!"
echo "==================================="
echo ""
echo "Access your application at:"
echo "  Application: http://localhost"
echo "  PhpMyAdmin: http://localhost:8080"
echo ""
echo "Default test account:"
echo "  Email: xingyee@gmail.com"
echo "  Password: 12345"
echo "  URL: http://localhost/admin-login"
echo ""
