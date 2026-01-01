#!/bin/bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
docker build --tag backend:latest --file $SCRIPT_DIR/../dockerfiles/Dockerfile $SCRIPT_DIR/..