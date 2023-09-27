FROM debian:bullseye

#Install necessary package from php

RUN apt-get update && apt-get -y install \
wget \
php7.4 \
php7.4-cgi \
php7.4-mysql \
php7.4-pgsql \
php7.4-pgsql \
php7.4-fpm \
php7.4-mbstring \
&& rm -rf /var/lib/apt/lists/*

#Create the folder to enable php start
RUN mkdir /run/php

#Copy the necessary tools to keep the php working
COPY ./conf/www.conf /var/www/html/
RUN  rm -rf /etc/php/7.4/fpm/pool.d/www.conf\
&& mv /var/www/html/www.conf /etc/php/7.4/fpm/pool.d/

#Download adminer
RUN	mkdir -p /usr/share/adminer \
&& cd /usr/share/adminer/ \
&& wget "http://www.adminer.org/latest.php" -O /usr/share/adminer/index.php \
&& chmod -R 755 /usr/share/adminer
# Starting php
CMD [ "/usr/sbin/php-fpm7.4", "-F" ]
