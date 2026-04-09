FROM debian:bullseye

RUN apt update && \
    apt upgrade -y && \
    apt install vsftpd sudo ftp -y && \
    rm -rf /var/lib/apt/lists/*

COPY conf/setup_ftp.sh setup_ftp.sh
COPY conf/vsftpd.conf /etc/vsftpd.conf

RUN chmod 777 setup_ftp.sh && \
    chmod -R 777 /etc/vsftpd.conf

ENTRYPOINT ["/setup_ftp.sh"]