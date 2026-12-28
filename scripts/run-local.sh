#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
port=${PORT:-4200}
docker build -t client:local .
exec docker run --rm -p "127.0.0.1:${port}:80" "client:local"
