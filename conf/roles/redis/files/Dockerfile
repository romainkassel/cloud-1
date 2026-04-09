FROM debian:bullseye

RUN apt update && \
    apt upgrade -y && \
    apt install sudo wget php php-mysql redis-server php-redis ftp -y

COPY conf/setup_redis.sh setup_redis.sh

RUN chmod 755 setup_redis.sh

ENTRYPOINT ["/setup_redis.sh"]