#!/bin/bash

docker exec -it $(docker ps --filter "name=database-database-1" --filter "name=simple-invoice-system-database-1" --format "{{.Names}}" | head -1) mariadb --database invoice --user user --password