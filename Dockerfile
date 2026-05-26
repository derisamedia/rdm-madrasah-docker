FROM php:7.4-apache

RUN apt-get update && apt-get install -y \
    libmariadb-dev \
    libpng-dev \
    libjpeg-dev \
    libzip-dev \
    unzip \
    wget \
    && docker-php-ext-install mysqli gd zip

ARG TARGETARCH

RUN case "${TARGETARCH}" in \
    "amd64")  ARCH="x86-64"  ;; \
    "arm64")  ARCH="aarch64" ;; \
    "arm")    ARCH="armv7l"  ;; \
    *)        ARCH="x86-64"  ;; \
    esac && \
    wget --no-check-certificate https://downloads.ioncube.com/loader_downloads/ioncube_loaders_lin_${ARCH}.tar.gz -O /tmp/ioncube.tar.gz && \
    tar -xvzf /tmp/ioncube.tar.gz -C /tmp && \
    cp /tmp/ioncube/ioncube_loader_lin_7.4.so $(php -r "echo ini_get('extension_dir');") && \
    echo "zend_extension=ioncube_loader_lin_7.4.so" > /usr/local/etc/php/conf.d/00-ioncube.ini && \
    rm -rf /tmp/ioncube.tar.gz /tmp/ioncube

RUN a2enmod rewrite

COPY RDMhosting.zip /var/www/html/
COPY ["Update Rev.20260505000618.zip", "/var/www/html/update.zip"]
WORKDIR /var/www/html/

RUN unzip RDMhosting.zip && rm RDMhosting.zip && \
    unzip -o update.zip && rm update.zip && \
    chown -R www-data:www-data /var/www/html/

EXPOSE 80