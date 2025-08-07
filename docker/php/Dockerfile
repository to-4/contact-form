FROM php:8.1-fpm

COPY php.ini /usr/local/etc/php/

# UID/GIDを受け取る(wsl対応、ファイル権限問題対策)
ARG UID=1000
ARG GID=1000

RUN apt update \
  && apt install -y default-mysql-client zlib1g-dev libzip-dev unzip \
  && docker-php-ext-install pdo_mysql zip

# UID/GIDをwww-dataに適用（ここが重要）(wsl対応、ファイル権限問題対策)
RUN usermod -u ${UID} www-data && groupmod -g ${GID} www-data

RUN curl -sS https://getcomposer.org/installer | php \
  && mv composer.phar /usr/local/bin/composer \
  && composer self-update

WORKDIR /var/www

# これを最後に追加（ここが決定的に重要）
USER www-data

