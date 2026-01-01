#!/bin/bash

flutter build web

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
docker build --tag frontend:latest --file $SCRIPT_DIR/../dockerfiles/local.Dockerfile $SCRIPT_DIR/..