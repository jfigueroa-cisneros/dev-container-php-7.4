# PHP 7.4 Dev Container

A complete development environment for PHP 7.4 projects with Apache, MySQL, and email testing capabilities.

## Features

- **PHP 7.4** - Latest PHP 7.4 runtime
- **Apache 2.4** - Web server with HTTP/HTTPS support
- **MySQL** - Relational database (via Docker Compose)
- **Mailpit** - Local email testing and debugging
- **Composer** - PHP dependency manager
- **Ubuntu-based** - Linux environment for consistent development

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop) or Docker Engine
- [VS Code](https://code.visualstudio.com/) with [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)

## Quick Start

### 1. Open in Dev Container

1. Clone or open this repository in VS Code
2. When prompted, click **"Reopen in Container"** or:
   - Press `Ctrl+Shift+P` (or `Cmd+Shift+P` on Mac)
   - Search for **"Dev Containers: Reopen in Container"**
   - Select it to build and start the environment

### 2. Access Your Application

Once the container is running:

- **HTTP**: http://localhost:81
- **HTTPS**: https://localhost:82
- **Mailpit Web UI**: http://localhost:8025 (for email testing)

## Port Mapping

| Service | Container Port | Host Port | Purpose |
|---------|-----------------|-----------|---------|
| Apache HTTP | 80 | 81 | Web server (HTTP) |
| Apache HTTPS | 443 | 82 | Web server (HTTPS) |
| Mailpit SMTP | 1025 | 1025 | Email capture |
| Mailpit Web | 8025 | 8025 | Email UI |

## Configuration Files

- `.devcontainer/devcontainer.json` - VS Code dev container configuration
- `.devcontainer/Dockerfile` - Container image definition
- `.devcontainer/docker-compose.yml` - Multi-service orchestration
- `.devcontainer/docker-entrypoint.sh` - Container startup script
- `.devcontainer/apache-site.conf` - Apache HTTP configuration
- `.devcontainer/apache-ssl-site.conf` - Apache HTTPS configuration

## Common Tasks

### Install PHP Dependencies

```bash
composer install
```

### Update PHP Dependencies

```bash
composer update
```

### Access MySQL

The MySQL service is defined in `docker-compose.yml`. Connection details:
- Use the service name `mysql` as the host when connecting from the container
- Or use `localhost` with port mapping if connecting from host

### Email Testing

Navigate to http://localhost:8025 to view all emails sent during development. Configure your application to send to `mailpit:1025` for SMTP.

## Environment Variables

The following environment variables are pre-configured:

- `COMPOSER_ALLOW_SUPERUSER=1` - Allows Composer to run as root
- `APACHE_RUN_USER=www-data` - Apache user
- `APACHE_RUN_GROUP=www-data` - Apache group

## Resource Limits

- **Memory Limit**: 4GB (soft), 2GB (hard)
- Adjust in `.devcontainer/docker-compose.yml` if needed

## Troubleshooting

### Container won't start
- Ensure Docker is running
- Check that ports 81, 82, 1025, and 8025 are available
- Run `Docker: View Logs` in VS Code for detailed error messages

### Permission issues
- The dev container automatically fixes file permissions on startup
- If needed, run: `sudo chgrp -R www-data ./ && sudo chmod -R 775 ./`

### Slow performance
- Check Docker resource allocation
- Consider increasing memory limits in `docker-compose.yml`

## Documentation

For more information on Dev Containers, see the [official documentation](https://containers.dev).
