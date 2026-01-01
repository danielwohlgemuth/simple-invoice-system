#!/bin/bash

# If the first argument is not a file or is empty, exit
if [ ! -f "$1" ] || [ -z "$1" ]; then
    echo "Usage: $0 <file>"
    exit 1
fi

unzip $1 -d $(dirname $1)

docker load --input $(dirname $1)/frontend/build/frontend.tar