#!/bin/bash

# ************************************************************************** */
# Docker cleaning                                                            */
# ************************************************************************** */

# Stop containers

cd /opt/inception/srcs/
docker compose stop

# Remove images
docker system prune -a --volumes -f

# Remove volume folders

rm -rf /home/rkassel/data

# Remove volumes
docker volume rm srcs_adminer
docker volume rm srcs_mariadb
docker volume rm srcs_wordpress

# Remove App
cd /opt
rm -rf inception/
rm -rf containerd/

# Check everything has been cleaned

## Processes
docker ps

## Images
docker image ls

## Volumes
docker volume ls

## App
ls