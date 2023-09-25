FROM debian:bullseye

#Install necessary package from php

RUN apt-get update && apt-get -y install \
wget \
php \
php-cgi \
php-mysql \
php-fpm \
php-pdo \
php-gd php-cli \
php-mbstring \
default-mysql-client \
&& rm -rf /var/lib/apt/lists/*

#Create the folder to enable php start
RUN mkdir /run/php

#Copy the necessary tools to download wordpress

COPY ./conf/www.conf /var/www/html/
RUN mv /var/www/html/www.conf /etc/php/7.4/fpm/pool.d/
#COPY ./conf/www.conf /etc/php/7.4/fpm/pool.d/
# Installing wp-cli
WORKDIR /var/www/html/wordpress
RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
&& chmod +x wp-cli.phar \
&& mv wp-cli.phar /usr/local/bin/wp \
&& wp cli update --allow-root \
&& wp core download --allow-root

#Launch script
COPY ./conf/create_wordpress.sh /usr/local/bin

RUN chmod +x /usr/local/bin/create_wordpress.sh
ENTRYPOINT ["create_wordpress.sh"]

RUN chmod -R 777 /var/www/html/ \
&& chown -R nobody:nogroup /var/www/html/
CMD [ "/usr/sbin/php-fpm7.4", "-F" ]
