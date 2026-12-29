FROM php:7.4-apache

ADD --chmod=0755 https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions /usr/local/bin/
RUN install-php-extensions mysqli gd zip exif

RUN a2enmod rewrite expires headers deflate
COPY docker/apache.conf /etc/apache2/conf-enabled/zz-trieutien.conf
COPY docker/php.ini /usr/local/etc/php/conf.d/zz-trieutien.ini
