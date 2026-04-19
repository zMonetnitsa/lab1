
FROM ubuntu:22.04


ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8


RUN apt-get update


COPY laba1-alena_1.0.0_amd64.deb /tmp/package.deb


RUN dpkg -i /tmp/package.deb || apt-get install -f -y && rm /tmp/package.deb


COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh


ENTRYPOINT ["/entrypoint.sh"]
