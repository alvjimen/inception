#!/bin/sh
if [ -f /var/www/html/wordpress/wp-config.php ]
then
	echo "wordpress already downloaded"
else
	echo "configuration wordpress ..."
	cd /var/www/html/wordpress
	echo config create
	wp config create --allow-root --dbhost=$MYSQL_HOSTNAME --dbpass=$MYSQL_PASSWORD --dbuser=$MYSQL_USER --dbname=$MYSQL_DATABASE
	wp db create --allow-root
	wp core install --url=alvjimen.42.fr --title=alvjimen --admin_user=alvjimen --admin_password=a --admin_email=alvjimen@duck.com --allow-root
	echo "New user"
	wp user create test test@example.com --role=author --user_pass=a --allow-root	
fi
exec "$@"
