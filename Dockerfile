FROM php:8.2-apache

# install ioncube loader
RUN curl -fsSL https://downloads.ioncube.com/loader_downloads/ioncube_loaders_lin_x86-64.tar.gz \
    | tar xz -C /tmp

RUN cp /tmp/ioncube/ioncube_loader_lin_8.2.so /usr/local/lib/php/extensions/no-debug-non-zts-20220829/

RUN echo "zend_extension=/usr/local/lib/php/extensions/no-debug-non-zts-20220829/ioncube_loader_lin_8.2.so" \
    > /usr/local/etc/php/conf.d/00-ioncube.ini

COPY . /var/www/html

EXPOSE 80
