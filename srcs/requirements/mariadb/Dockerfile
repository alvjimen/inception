FROM debian:buster
#Install packages
RUN apt-get update && apt-get -y install mariadb-server mariadb-client && rm -rf /var/lib/apt/lists/*
RUN mkdir -p /var/run/mysqld && chown -R mysql:mysql /var/run/mysqld\
&& chmod 777 /var/run/mysqld

COPY conf/create_db.sh /usr/local/bin
RUN chmod +x /usr/local/bin/create_db.sh
COPY conf/wordpress.sql /usr/local/bin
ENV MYSQL_HOSTNAME=mariadb
ENV MYSQL_DATABASE=wordpress
ENV MYSQL_USER=user
ENV MYSQL_PASSWORD=Superduperpassword0
ENV MYSQL_ROOT_PASSWORD=Superduperpassword1
RUN /usr/local/bin/create_db.sh
EXPOSE 3306
CMD ["mysqld", "--bind-address=0.0.0.0"]
