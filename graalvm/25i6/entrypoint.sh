#!/bin/bash
# Startup script for Pterodactyl Wings.
# Wings passes the server's startup command in $STARTUP with {{VARIABLE}} placeholders.

cd /home/container || exit 1

# Address other tools in the container can reach the server on.
INTERNAL_IP=$(ip route get 1 2>/dev/null | awk '{print $(NF-2); exit}')
export INTERNAL_IP

java -version

# {{VARIABLE}} becomes ${VARIABLE}, then the shell fills in the values.
MODIFIED_STARTUP=$(echo -e "${STARTUP}" | sed -e 's/{{/${/g' -e 's/}}/}/g')
echo -e ":/home/container$ ${MODIFIED_STARTUP}"

# shellcheck disable=SC2086
eval ${MODIFIED_STARTUP}
