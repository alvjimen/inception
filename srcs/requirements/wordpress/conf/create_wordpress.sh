#!/bin/sh
if [ -f /var/www/html/wordpress/wp-config.php ]
then
	echo "wordpress already downloaded"
else
	echo "configuration wordpress ..."
	cd /var/www/html/wordpress
	echo config create
	wp config create --allow-root --dbhost=$MYSQL_HOSTNAME --dbpass=$MYSQL_PASSWORD --dbuser=$MYSQL_USER --dbname=$MYSQL_DATABASE
	echo $WP_URL
	wp db create --allow-root
	wp core install --url=$WP_URL --title=$WP_TITLE --admin_user=$WP_ADMIN --admin_password=$WP_ADMIN_PASS --admin_email=$WP_ADMIN_MAIL --allow-root
	echo "New user"
	wp user create $WP_NEW_USER_NAME $WP_NEW_USER_MAIL --role=$WP_NEW_USER_ROLE --user_pass=$WP_NEW_USER_PASS --allow-root	
	echo "This Start working now"

fi
exec "$@"
