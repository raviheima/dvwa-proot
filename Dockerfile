FROM docker.io/library/php:8-apache

LABEL org.opencontainers.image.source=https://github.com/digininja/DVWA
LABEL org.opencontainers.image.description="DVWA pre-built image."
LABEL org.opencontainers.image.licenses="gpl-3.0"

WORKDIR /var/www/html

# https://www.php.net/manual/en/image.installation.php
RUN apt-get update \
 && export DEBIAN_FRONTEND=noninteractive \
 && apt-get install -y zlib1g-dev libpng-dev mariadb-server libjpeg-dev libfreetype6-dev iputils-ping git zip unzip 7zip  \
 && apt-get clean -y && rm -rf /var/lib/apt/lists/* \
 && docker-php-ext-configure gd --with-jpeg --with-freetype \
 && a2enmod rewrite \
 # Use pdo_sqlite instead of pdo_mysql if you want to use sqlite
 && docker-php-ext-install gd mysqli pdo pdo_mysql

COPY --from=composer:latest /usr/bin/composer /usr/local/bin/composer


RUN git clone --depth 1 https://github.com/digininja/DVWA.git /tmp/dvwa \
 && cp -a /tmp/dvwa/. . && rm -rf /tmp/dvwa \
 && cp config/config.inc.php.dist config/config.inc.php \
 && chown -R www-data:www-data .

# This is configuring the stuff for the API
RUN cd /var/www/html/vulnerabilities/api \
 && composer install


# Enable RFI
RUN echo "allow_url_include=On" > /usr/local/etc/php/conf.d/99-dvwa.ini

COPY start.sh /start.sh
CMD ["bash", "/start.sh"]
