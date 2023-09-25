#!/bin/bash
echo $FTP_USER >> /etc/vsftpd.userlist \
&& useradd $FTP_USER -M -d /var/www/html/wordpress/ \
&& echo -e "$FTP_PASS\n$FTP_PASS\n"| passwd $FTP_USER

exec "$@"
