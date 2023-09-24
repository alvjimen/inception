#!/bin/sh
if [ -f /var/www/html/wordpress/wp-config.php ]
then
	echo "wordpress already downloaded"
else
	echo "configuration wordpress ..."
	cd /var/www/html/wordpress
	wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
	chmod +x wp-cli.phar
	mv wp-cli.phar /usr/local/bin/wp
	#Inport env variables in the config file 
	wp cli update --allow-root
	wp core download --allow-root
	echo config create
	wp config create --allow-root --dbhost=$MYSQL_HOSTNAME --dbpass=$MYSQL_PASSWORD --dbuser=$MYSQL_USER --dbname=$MYSQL_DATABASE
	echo config created
	wp db create --allow-root
        wp core install --url=alvjimen.42.fr --title=alvjimen --admin_user=alvjimen --admin_password=a --admin_email=alvjimen@duck.com --allow-root
	wp plugin install redis-cache --allow-root
#	sed -i "s/username_here/$MYSQL_USER/g" wp-config-sample.php
#	sed -i "s/password_here/$MYSQL_PASSWORD/g" wp-config-sample.php
#	sed -i "s/localhost/$MYSQL_HOSTNAME/g" wp-config-sample.php
#	sed -i "s/database_name_here/$MYSQL_DATABASE/g" wp-config-sample.php
#	mv wp-config-sample.php wp-config.php
	# Installing WP
	#Configuring REDIS-object-cache
	sed -i "s/<?php/<?php\ndefine('WP_REDIS_HOST', \'$REDIS_HOST\');\ndefine('WP_REDIS_PORT', '6379');/" wp-config.php
	# allow filesystem redis
	sed -i "s/<?php/<?php\ndefine('FS_METHOD', 'direct');/" wp-config.php	
	wp plugin activate redis-cache --allow-root
	# add a new user
	echo "New user"
	wp user create test test@example.com --role=author --user_password=a --allow-root	
fi
exec "$@"
