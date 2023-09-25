FROM debian:bullseye
EXPOSE 9443
RUN apt-get update \
&& apt-get -y install wget \
&& rm -rf /var/lib/apt/lists/*
#download a version of portainer
RUN wget https://github.com/portainer/portainer/releases/download/2.19.1/portainer-2.19.1-linux-amd64.tar.gz \
&& tar -xvf portainer-2.19.1-linux-amd64.tar.gz


CMD ["/portainer/portainer"]

