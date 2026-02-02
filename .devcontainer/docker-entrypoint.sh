#!/bin/bash
set -e

# Create necessary directories with proper permissions
mkdir -p /home/vscode/.local/share/mkcert
chown -R vscode:vscode /home/vscode/.local
chown -R vscode:vscode /etc/apache2/ssl

# Generate mkcert certificates if they don't exist
if [ ! -f /etc/apache2/ssl/localhost.pem ] || [ ! -f /etc/apache2/ssl/localhost-key.pem ]; then
    echo "Generating self-signed certificates with mkcert..."
    
    # Export CAROOT to avoid permission issues
    export CAROOT=/home/vscode/.local/share/mkcert
    
    # Install mkcert CA if not already installed
    sudo -u vscode /home/vscode/.local/bin/mkcert -install 2>&1 || true
    
    # Generate certificates
    if ! sudo -u vscode /home/vscode/.local/bin/mkcert -cert-file /etc/apache2/ssl/localhost.pem -key-file /etc/apache2/ssl/localhost-key.pem localhost 127.0.0.1 ::1 2>&1; then
        echo "Warning: mkcert certificate generation failed, continuing with existing certificates"
    fi
    
    # Fix permissions for Apache
    chmod 644 /etc/apache2/ssl/localhost.pem 2>/dev/null || true
    chmod 644 /etc/apache2/ssl/localhost-key.pem 2>/dev/null || true
    
    echo "Certificates generated successfully"
fi

# Ensure Apache can read the certificates
chown www-data:www-data /etc/apache2/ssl/localhost*.pem 2>/dev/null || true

# Start Apache in foreground with proper signal handling
. /etc/apache2/envvars
exec /usr/sbin/apache2 -DFOREGROUND
