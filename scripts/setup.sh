#!/bin/bash

# ************************************************************************** */
# Installing Ansible                                                         */
# ************************************************************************** */

sudo apk update
sudo apk upgrade
sudo apk add ansible

# ************************************************************************** */
# Installing community.docker to execute docker-compose.yml                  */
# ************************************************************************** */

ansible-galaxy collection install community.docker

# ************************************************************************** */
# Executing Ansible Playbook                                                 */
# ************************************************************************** */

cd conf/
ansible-playbook -i inventory.ini deploy.yml