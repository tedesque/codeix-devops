FROM dunglas/frankenphp:latest

# Instalar extensões PHP necessárias para Laravel
RUN install-php-extensions \
    pdo \
    pdo_pgsql \
    pgsql \
    zip \
    intl \
    mbstring \
    xml \
    bcmath \
    ctype \
    json \
    tokenizer \
    xmlwriter \
    xmlreader \
    iconv \
    sodium \
    curl \
    openssl \
    gd \
    exif

# Criar usuário www-data para permissões
RUN usermod -u 1000 www-data

WORKDIR /var/www/html

EXPOSE 80

CMD ["frankenphp", "server", "--config", "/etc/caddy/Caddyfile"]