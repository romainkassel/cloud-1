FROM debian:bullseye

ARG DOMAIN_NAME

RUN apt update && \
    apt upgrade -y && \
    apt install adminer wget sudo git -y && \
    rm -rf /var/lib/apt/lists/*

COPY /conf/setup_adminer.sh setup_adminer.sh

RUN chmod -R 755 setup_adminer.sh

ENTRYPOINT ["/setup_adminer.sh"]