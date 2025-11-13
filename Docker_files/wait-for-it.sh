#!/usr/bin/env bash
# wait-for-it.sh - best-effort script to wait for a TCP host:port to become available
# Usage: wait-for-it.sh host:port [-t timeout]

set -e

TIMEOUT=60

usage() {
  echo "Usage: $0 host:port [-t seconds] -- command args"
  exit 1
}

if [ "$#" -lt 1 ]; then
  usage
fi

HOST_PORT=$1
shift

if [ "$1" = "-t" ]; then
  TIMEOUT=$2
  shift 2
fi

HOST=$(echo $HOST_PORT | cut -d: -f1)
PORT=$(echo $HOST_PORT | cut -d: -f2)

echo "Waiting for $HOST:$PORT (timeout: ${TIMEOUT}s) ..."
count=0
until nc -z $HOST $PORT >/dev/null 2>&1; do
  sleep 1
  count=$((count+1))
  if [ $count -ge $TIMEOUT ]; then
    echo "Timeout waiting for $HOST:$PORT"
    exit 1
  fi
done
echo "$HOST:$PORT is available"

if [ $# -gt 0 ]; then
  exec "$@"
fi
