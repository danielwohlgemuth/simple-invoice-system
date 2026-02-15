#!/bin/bash

echo "See the \033[1mpassword\033[0m in the docker-compose.yml file"
docker exec -it $(docker ps --filter "name=database-database-1" --filter "name=simple-invoice-system-database-1" --format "{{.Names}}" | head -1) mariadb --database invoice --user user --password