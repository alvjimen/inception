FROM debian:bullseye
#Install the package
RUN apt-get update \
&& apt-get -y install vsftpd \
ftp\
&& rm -rf /var/lib/apt/lists/*
# configurate ftp
RUN sed -i "s/#write_enable/write_enable/"  /etc/vsftpd.conf \
&& sed -i "s/#chroot_local_user/chroot_local_user/" /etc/vsftpd.conf \
&& echo "wp" >> /etc/vsftpd.userlist \
&& echo "userlist_enable=YES\nuserlist_file=/etc/vsftpd.userlist\nuserlist_deny=NO" >> /etc/vsftpd.conf \
&& echo "pasv_min_port=40000\npasv_max_port=50000" >> /etc/vsftpd.conf \
&& echo "allow_writeable_chroot=YES" >> /etc/vsftpd.conf \
&& mkdir -p /var/run/vsftpd/empty /var/www/html/wordpress\
&& useradd wp -M -d /var/www/html/wordpress/ \
&& echo "a\na\n"| passwd wp

EXPOSE 20-21
EXPOSE 40000-50000
CMD ["vsftpd", "/etc/vsftpd.conf"]
