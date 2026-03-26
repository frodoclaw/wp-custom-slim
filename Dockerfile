FROM php:8.4-fpm-alpine

RUN set -eux; \
    apk add --no-cache --virtual .build-deps \
        $PHPIZE_DEPS \
        freetype-dev \
        libjpeg-turbo-dev \
        libpng-dev \
        libwebp-dev \
        libzip-dev \
        icu-dev \
        oniguruma-dev \
        curl \
        tar; \
    apk add --no-cache \
        freetype \
        libjpeg-turbo \
        libpng \
        libwebp \
        libzip \
        icu-data-full \
        icu-libs \
        bash; \
    docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp; \
    docker-php-ext-install -j"$(nproc)" \
        gd \
        mysqli \
        pdo_mysql \
        zip \
        intl \
        exif \
        opcache; \
    runDeps="$( \
        scanelf --needed --nobanner --format '%n#p' --recursive /usr/local/lib/php/extensions \
            | tr ',' '\n' \
            | sort -u \
            | awk 'system("[ -e /usr/local/lib/" $1 " ]") == 0 { next } { print "so:" $1 }' \
    )"; \
    apk add --no-cache --virtual .phpext-rundeps $runDeps; \
    apk del .build-deps; \
    rm -rf /tmp/* /var/cache/apk/*

ARG WP_VERSION=6.9.4
WORKDIR /var/www/html
RUN set -eux; \
    curl -fsSL "https://wordpress.org/wordpress-${WP_VERSION}.tar.gz" -o /tmp/wordpress.tar.gz; \
    tar -xzf /tmp/wordpress.tar.gz -C /tmp; \
    cp -a /tmp/wordpress/. /var/www/html/; \
    rm -rf /tmp/wordpress /tmp/wordpress.tar.gz; \
    mkdir -p /var/www/html/wp-content; \
    chown -R www-data:www-data /var/www/html

COPY php.ini /usr/local/etc/php/conf.d/zz-custom.ini
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 9000
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["php-fpm"]
