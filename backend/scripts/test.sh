#!/bin/bash

docker compose -f docker-compose.test.yml up -d test-database

attempt=0
while [ $attempt -lt 60 ] && ! docker exec test-database mysqladmin --user=test_user --password=test_password --host "127.0.0.1" --port 3306 ping --silent &> /dev/null
do
    echo "Waiting for database connection ($attempt/60)"
    attempt=$((attempt+1))
    sleep 1
done

if [ $attempt -eq 60 ]
then
    echo "Database connection timeout"
    docker compose -f docker-compose.test.yml down
    exit 1
fi

DATABASE_PORT=3307 DATABASE_USER=test_user DATABASE_PASSWORD=test_password DATABASE_NAME=test_invoice dart test test/integration/ --concurrency=1 --chain-stack-traces

docker compose -f docker-compose.test.yml down