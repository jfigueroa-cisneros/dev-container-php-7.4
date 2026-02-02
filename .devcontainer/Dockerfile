FROM php:7.4-apache

ENV DEBIAN_FRONTEND=noninteractive

# Install basic tools and PHP extensions needed for Laravel
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
    ca-certificates curl wget git unzip zip build-essential \
    libzip-dev libpng-dev libonig-dev default-mysql-client default-libmysqlclient-dev gnupg2 \
    libicu-dev libnss3-tools sudo \
    && docker-php-ext-install zip bcmath pcntl pdo_mysql intl \
    && a2enmod rewrite headers ssl \
    && rm -rf /var/lib/apt/lists/*


# Install Composer
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Set PHP memory limit to prevent PHPStan crashes
RUN echo "memory_limit = 2G" >> /usr/local/etc/php/php.ini-development \
    && echo "memory_limit = 2G" >> /usr/local/etc/php/php.ini-production \
    && echo "memory_limit = 2G" | tee /usr/local/etc/php/conf.d/memory-limit.ini

# Install Mailpit for local mail testing
RUN curl -sL https://github.com/axllent/mailpit/releases/download/v1.21.0/mailpit-linux-amd64.tar.gz | tar -xz -C /usr/local/bin

# Node (LTS) for frontend tooling (optional but useful for Laravel)
RUN curl -fsSL https://deb.nodesource.com/setup_lts.x | bash - \
    && apt-get update \
    && apt-get install -y --no-install-recommends nodejs \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g pnpm sass

# Create a non-root 'vscode' user to match devcontainer expectations
RUN groupadd -g 1000 vscode || true \
    && useradd -m -u 1000 -g 1000 -s /bin/bash vscode || true \
    && mkdir -p /home/vscode/.composer /home/vscode/.local/bin && chown -R vscode:vscode /home/vscode \
    && echo 'vscode ALL=(ALL) NOPASSWD: ALL' >> /etc/sudoers.d/vscode

# Install mkcert as vscode user
RUN sudo -u vscode wget -O /home/vscode/.local/bin/mkcert https://github.com/FiloSottile/mkcert/releases/download/v1.4.4/mkcert-v1.4.4-linux-amd64 \
    && chmod +x /home/vscode/.local/bin/mkcert

# Create SSL directory with proper permissions
RUN mkdir -p /etc/apache2/ssl && chown vscode:vscode /etc/apache2/ssl && chmod 755 /etc/apache2/ssl

# Copy Apache configuration
COPY .devcontainer/apache-site.conf /etc/apache2/sites-available/000-default.conf
COPY .devcontainer/apache-ssl-site.conf /etc/apache2/sites-available/default-ssl.conf
RUN a2ensite default-ssl

# Copy entrypoint script
COPY .devcontainer/docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

WORKDIR /workspace

ENV PATH="/home/vscode/.local/bin:/home/vscode/.composer/vendor/bin:${PATH}"

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]

EXPOSE 80 443 1025 8025