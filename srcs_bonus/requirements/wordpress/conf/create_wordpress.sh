#!/bin/sh

if [ -f /var/www/html/wordpress/wp-config.php ]
then
	echo "wordpress already downloaded"
else
	echo "configuration wordpress ..."

	#Inport env variables in the config file
	cd /var/www/html/wordpress
	sed -i "s/username_here/$MYSQL_USER/g" wp-config-sample.php
	sed -i "s/password_here/$MYSQL_PASSWORD/g" wp-config-sample.php
	sed -i "s/localhost/$MYSQL_HOSTNAME/g" wp-config-sample.php
	sed -i "s/database_name_here/$MYSQL_DATABASE/g" wp-config-sample.php
	mv wp-config-sample.php wp-config.php
	# Installing WP
	#Configuring REDIS-object-cache
	sed -i "s/<?php/<?php\ndefine('WP_REDIS_HOST', \'$REDIS_HOST\');\ndefine('WP_REDIS_PORT', '6379');/" wp-config.php
fi
exec "$@"
