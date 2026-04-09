# cloud1

## Commands

# Edit secret vault file
`ansible-vault edit secrets.yml`

# Reboot server instance
`reboot`

## Test services deployed independently

### MariaDB

#### From container as root

1. Access container shell: `docker exec -it mariadb sh`
2. Connect to mariadb client as root: `mariadb -u root -p'{db_root_password}'`
3. Show databases from client: `SHOW DATABASES;`

#### From container as user

1. Quit client: `\q`
2. Connect to mariadb client as user: `mariadb -u {MYSQL_USER} -p'{db_password}'`
3. Show databases from client: `SHOW DATABASES;`

### Adminer

#### From container

1. Access container shell: `docker exec -it adminer sh`
2. Update APT: `apt update`
3. Install curl: `apt install curl -y`
4. Curl localhost URL: `curl localhost:8000/adminer -I`

#### From server

1. Get container IP: `docker inspect adminer | grep IPAddress`
2. Curl IP: `curl http://x.x.x.x:8000/adminer -I`

### Wordpress

#### From container

1. Access container shell: `docker exec -it wordpress sh`
2. Update APT: `apt update`
3. Install iproute2: `apt install iproute2 -y`
4. Check that PHP-FPM is listenning: `ss -tunlp`

#### From server

`docker logs wordpress`

### Redis

#### From container

1. Access container shell: `docker exec -it redis sh`
2. Test response server: `redis-cli PING`
3. Test data writing into cache: `redis-cli SET test_key "test"`
4. Test data reading from cache: `redis-cli GET test_key`

### FTP

#### From FileZilla

See steps here: [https://github.com/romainkassel/10_inception](https://github.com/romainkassel/10_inception)

### Grafana

#### From container

1. Access container shell: `docker exec -it grafana sh`
2. Update APT: `apt update`
3. Install curl: `apt install curl -y`
4. Curl localhost URL: `curl localhost:3000/grafana -IL`

#### From server

1. Get container IP: `docker inspect grafana | grep IPAddress`
2. Curl IP: `curl http://x.x.x.x:3000/grafana -IL`

### Nginx

#### From server

Curl root website URL: `curl https://localhost:443 -Ik`

## Container size optimization

| Service | Size BEFORE optimization | Size AFTER optimization | Size saved |
| ------------- | ------------- | ------------- | ------------- |
| nginx | 301MB | 229MB | 72MB |
| grafana | 1.1GB | 1.03GB | 70MB |
| ftp | 257MB | 221MB | 36MB |
| redis | 342MB | 288MB | 54MB |
| wordpress | 435MB | 364MB | 71MB |
| adminer | 386MB | 314MB | 72MB |
| mariadb | 618MB | 465MB | 153MB |
|  |  |  | 528MB |

## Sources

- Install docker on server instance through Ansible tasks: [How to install Docker using Ansible on Ubuntu](https://www.hostinger.com/tutorials/how-to-use-ansible-to-install-docker?utm_source=google&utm_medium=cpc&utm_id=22523766166&utm_campaign=Generic-Tutorials-DSA-t3|NT:Se|Lang:EN|LO:FR&utm_term=&utm_content=750581688717&gad_source=1&gad_campaignid=22523766166&gclid=Cj0KCQjwyr3OBhD0ARIsALlo-OltpIZdQ3_Ggf6HCyktpVu3FWwNAhm-S9a-qeR9SkkZuM6m75dJWtoaAsTjEALw_wcB)
