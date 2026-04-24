FROM php:7.4.33-apache

RUN apt update

RUN apt install mariadb-server mariadb-client -y

RUN docker-php-ext-install mysqli

COPY phpmyadmin /var/www/phpmyadmin
COPY testsite /var/www/testsite

RUN rm /var/www/phpmyadmin/config.sample.inc.php

COPY vhosts/phpmyadmin.conf /etc/apache2/sites-available/phpmyadmin.conf
COPY vhosts/testsite.conf /etc/apache2/sites-available/testsite.conf

RUN echo "Listen 82" >> /etc/apache2/ports.conf
RUN echo "Listen 83" >> /etc/apache2/ports.conf

RUN a2dissite 000-default
RUN a2ensite phpmyadmin
RUN a2ensite testsite

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
