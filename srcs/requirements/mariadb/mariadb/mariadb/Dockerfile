FROM debian:bullseye
#Install packages
RUN apt-get update && apt-get -y install mariadb-server mariadb-client && rm -rf /var/lib/apt/lists/*
RUN mkdir -p /var/lib/mysqld && chown -R mysql:mysql /var/lib/mysqld\
&& chmod 777 /var/lib/mysqld

COPY conf/create_db.sh /usr/local/bin
RUN chmod +x /usr/local/bin/create_db.sh
COPY conf/wordpress.sql /usr/local/bin
ENTRYPOINT ["/usr/local/bin/create_db.sh"]
EXPOSE 3306
CMD ["mysqld", "--bind-address=0.0.0.0"]
