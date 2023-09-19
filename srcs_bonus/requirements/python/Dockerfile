FROM debian:bullseye
#Install packages
RUN apt-get update \
&& apt-get -y install python3-pip \
&& mkdir cgi-bin \
&& touch cgi-bin/hello.py \
&& chmod +x cgi-bin/hello.py \
&& >> cgi-bin/hello.py echo "#!/usr/bin/env python3" \
&& >> cgi-bin/hello.py echo "" \
&& >> cgi-bin/hello.py echo "print(" \
&& >> cgi-bin/hello.py echo "\"\"\"\\" \
&& >> cgi-bin/hello.py echo "Content-Type: text/html" \
&& >> cgi-bin/hello.py echo "" \
&& >> cgi-bin/hello.py echo "<!DOCTYPE html>" \
&& >> cgi-bin/hello.py echo "<html lang=\"en\">" \
&& >> cgi-bin/hello.py echo "<body>" \
&& >> cgi-bin/hello.py echo "<h1>Hello, World!</h1>" \
&& >> cgi-bin/hello.py echo "</body>" \
&& >> cgi-bin/hello.py echo "</html>\"\"\"" \
&& >> cgi-bin/hello.py echo ")"

EXPOSE 8000

# start http-server
CMD [ "python3", "-m", "http.server", "--cgi" ]

