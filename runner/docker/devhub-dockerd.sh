#!/bin/sh
set -eu
# Containers cannot resolve the egress proxy by name, so it is offered on the fixed address of docker0.
socat TCP-LISTEN:3128,fork,reuseaddr TCP:egress:3128 &
export HTTP_PROXY=http://127.0.0.1:3128 HTTPS_PROXY=http://127.0.0.1:3128 NO_PROXY=localhost,127.0.0.1
# A crash leaves the pid file in the container's writable layer behind.
rm -f /var/run/docker.pid
# Only the workspace shares this localhost.
exec dockerd-entrypoint.sh dockerd --host=unix:///var/run/docker.sock --host=tcp://127.0.0.1:2375 --tls=false --bip=172.17.0.1/16
