#Precise with what our image will be built
FROM debian:bullseye

#Install nginx with RUN
RUN apt-get update && apt-get -y install nginx \
openssl \
&& rm -rf /var/lib/apt/lists/*

#Generate a self certificate
RUN openssl req -newkey rsa:4096 -x509 -sha256 -days 365 -nodes -out /etc/ssl/alvjimen.42.fr.pem -keyout /etc/ssl/alvjimen.42.fr.key -subj "/C=ES/ST=Madrid/L=Madrid/O=42 School/OU=alvjimen/CN=alvjimen.42.fr"

#Copy the new configuration inside nginx
COPY conf/nginx.conf /etc/nginx/conf.d
RUN chmod 777 /etc/nginx/conf.d/nginx.conf

EXPOSE 443

#CMD ["tail", "-F", "/dev/null"]
CMD ["nginx", "-g", "daemon off;"]
