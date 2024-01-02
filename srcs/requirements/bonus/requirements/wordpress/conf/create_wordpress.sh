#!/bin/sh
if [ -f /var/www/html/wordpress/wp-config.php ]
then
	echo "wordpress already downloaded"
else
	echo "configuration wordpress ..."
	cd /var/www/html/wordpress
#	wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
#	chmod +x wp-cli.phar
#	mv wp-cli.phar /usr/local/bin/wp
#	#Inport env variables in the config file 
#	wp cli update --allow-root
#	wp core download --allow-root
	echo config create
	wp config create --allow-root --dbhost=$MYSQL_HOSTNAME --dbpass=$MYSQL_PASSWORD --dbuser=$MYSQL_USER --dbname=$MYSQL_DATABASE
	wp db create --allow-root
	wp core install --url=$WP_URL --title=$WP_TITLE --admin_user=$WP_ADMIN --admin_password=$WP_ADMIN_PASS --admin_email=$WP_ADMIN_MAIL --allow-root
	echo "New user"
	wp user create $WP_NEW_USER_NAME $WP_NEW_USER_MAIL --role=$WP_NEW_USER_ROLE --user_pass=$WP_NEW_USER_PASS --allow-root	
	wp plugin install redis-cache --allow-root
	echo " #Configuring REDIS-object-cache"
	sed -i "s/<?php/<?php\ndefine('WP_REDIS_HOST', \'$REDIS_HOST\');\ndefine('WP_REDIS_PORT', '6379');/" wp-config.php
	# allow filesystem redis
	sed -i "s/<?php/<?php\ndefine('FS_METHOD', 'direct');/" wp-config.php	
	wp plugin activate redis-cache --allow-root
	echo "The compose is finish"
fi
exec "$@"
