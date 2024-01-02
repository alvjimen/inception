FROM debian:bullseye
#Install packages
# adding GPG key
RUN apt-get update \
&& apt-get -y install lsb-release \
curl \
gpg \
&& rm -rf /var/lib/apt/lists/* \
&& curl -fsSL https://packages.redis.io/gpg \
| gpg --dearmor -o /usr/share/keyrings/redis-archive-keyring.gpg \
&& echo "deb [signed-by=/usr/share/keyrings/redis-archive-keyring.gpg] https://packages.redis.io/deb $(lsb_release -cs) main" \
| tee /etc/apt/sources.list.d/redis.list \
&& apt-get update \
&& apt-get install -y redis-server

EXPOSE 6379

# start redis-server
CMD [ "redis-server", "--protected-mode", "no" ]

