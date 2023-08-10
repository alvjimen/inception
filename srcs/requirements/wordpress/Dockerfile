FROM debian:buster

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

#Copy the necessary tools to download wordpress

COPY ./conf/www.conf /var/www/html/

#Create the folder to enable php start

RUN mkdir /run/php

#Launch script
WORKDIR /var/www/html/
RUN rm -f /etc/php/7.3/fpm/pool.d/www.conf\
	&& mv ./www.conf /etc/php/7.3/fpm/pool.d/
RUN wget https://wordpress.org/latest.tar.gz\
	&& tar -xzvf latest.tar.gz && rm -rf latest.tar.gz
#Inport env variables in the config file
WORKDIR /var/www/html/wordpress
ENV MYSQL_HOSTNAME=mariadb
ENV MYSQL_DATABASE=wordpress
ENV MYSQL_USER=user
ENV MYSQL_PASSWORD=Superduperpassword0
ENV MYSQL_ROOT_PASSWORD=Superduperpassword1
RUN sed -i "s/username_here/$MYSQL_USER/g" wp-config-sample.php\
	&& sed -i "s/password_here/$MYSQL_PASSWORD/g" wp-config-sample.php\
	&& sed -i "s/localhost/$MYSQL_HOSTNAME/g" wp-config-sample.php\
	&& sed -i "s/database_name_here/$MYSQL_DATABASE/g" wp-config-sample.php\
	&& mv wp-config-sample.php wp-config.php
EXPOSE 9000
RUN echo "<?php phpinfo();" > info.php
CMD ["/usr/sbin/php-fpm7.3", "-F"]
