#!/bin/bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
docker compose --file $SCRIPT_DIR/../dockerfiles/docker-compose.yml up