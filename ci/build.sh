#!/bin/sh
# Builds the bundle and runs the tests in the container from ci/Dockerfile. Run from the repo
# root on an arm64 host with Docker; the Makefile then uses the same aarch64 flags as on the
# pi-Stomp.
# The pin check runs here, on the host: inside the container git wouldn't trust the mounted
# checkout and the check would skip itself.
set -e

sh tests/check_pins.sh

. ci/docker.sh

$docker build -q -t twin-crowns-build ci >/dev/null

# The container runs as root; hand build/ back to the runner's user either way.
$docker run --rm -v "$PWD:/src" -w /src twin-crowns-build sh -c "
    status=0
    make -j4 && make test || status=\$?
    chown -R $(id -u):$(id -g) build 2>/dev/null || true
    exit \$status
"
