#!/bin/sh

if [ -f /var/www/html/wordpress/wp-config.php ]
then
	echo "wordpress already downloaded"
else
	echo "configuration wordpress ..."
	#Update configuration file
	rm -rf /etc/php/7.4/fpm/pool.d/www.conf
	mv /var/www/html/www.conf /etc/php/7.4/fpm/pool.d/

	#Inport env variables in the config file
	cd /var/www/html/wordpress
	sed -i "s/username_here/$MYSQL_USER/g" wp-config-sample.php
	sed -i "s/password_here/$MYSQL_PASSWORD/g" wp-config-sample.php
	sed -i "s/localhost/$MYSQL_HOSTNAME/g" wp-config-sample.php
	sed -i "s/database_name_here/$MYSQL_DATABASE/g" wp-config-sample.php
	mv wp-config-sample.php wp-config.php
	# Installing WP
	wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
	# Installing redis-object-cache
	chmod +x wp-cli.phar && ./wp-cli.phar plugin install redis-object-cache --activate --allow-root
	#Configuring REDIS-object-cache
	sed -i "s/<?php/<?php\ndefine('ENABLE_CACHE', TRUE);\ndefine('WP_REDIS_HOST', \'$REDIS_HOST\');\ndefine('WP_REDIS_PORT', '6379');/" wp-config.php
fi
exec "$@"
