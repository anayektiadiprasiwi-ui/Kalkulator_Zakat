FROM php:8.2-cli

# Install ekstensi PHP & Composer
RUN apt-get update && apt-get install -y git unzip libzip-dev libsqlite3-dev \
    && docker-php-ext-install zip pdo pdo_sqlite

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /app
COPY . .

RUN composer install --no-dev --optimize-autoloader

# Jalankan server di port yang disediakan hosting (biasanya 8080/10000)
CMD sh -c "php artisan migrate --force && php -S 0.0.0.0:${PORT:-8000} -t public"