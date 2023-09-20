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
&& rm -rf /var/lib/apt/lists/*

#Create the folder to enable php start
RUN mkdir /run/php

#Copy the necessary tools to download wordpress

COPY ./conf/www.conf /var/www/html/
COPY ./conf/create_wordpress.sh /usr/local/bin

#Download wordpress
RUN	cd /var/www/html/\
&& wget https://wordpress.org/latest.tar.gz\
&& tar -xzvf latest.tar.gz\
&& rm -rf latest.tar.gz

RUN chmod -R 777 /var/www/html/wordpress/ \
&& chown -R www-data: /var/www/html/wordpress
#Launch script

RUN chmod +x /usr/local/bin/create_wordpress.sh
ENTRYPOINT ["create_wordpress.sh"]
CMD [ "/usr/sbin/php-fpm7.4", "-F" ]
