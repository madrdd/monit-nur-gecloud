#!/usr/bin/env bash
# Usage: docker-check.sh <container-name>
state=$(docker inspect -f '{{.State.Status}}' "$1" 2>/dev/null)

if [ "$state" = "running" ]; then
    exit 0
else
    exit 1
fi
