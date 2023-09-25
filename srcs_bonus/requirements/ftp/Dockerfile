FROM debian:bullseye
#Install the package
RUN apt-get update \
&& apt-get -y install vsftpd \
ftp\
&& rm -rf /var/lib/apt/lists/*
# configurate ftp
RUN sed -i "s/#write_enable/write_enable/"  /etc/vsftpd.conf \
&& sed -i "s/#chroot_local_user/chroot_local_user/" /etc/vsftpd.conf \
&& echo "userlist_enable=YES\nuserlist_file=/etc/vsftpd.userlist\nuserlist_deny=NO" >> /etc/vsftpd.conf \
&& echo "pasv_min_port=40000\npasv_max_port=40100" >> /etc/vsftpd.conf \
&& echo "allow_writeable_chroot=YES" >> /etc/vsftpd.conf \
&& mkdir -p /var/run/vsftpd/empty /var/www/html/wordpress

# configurate the user on vsftpd
COPY ./tools/user.sh /user.sh
ENTRYPOINT ["bash",  "/user.sh" ]

EXPOSE 20-21
EXPOSE 40000-40100
CMD ["vsftpd", "/etc/vsftpd.conf"]
