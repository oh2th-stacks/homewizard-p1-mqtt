#!/bin/sh
set -e

# Copy sample config file to /config/ if it is not already there.
# This lets users edit it on the host before the script uses it.
if [ ! -f /config/config.txt ]; then
    echo "No config.txt found in /config/ — copying sample config."
    cp /app/sample/homewizard-p1-mqtt.conf /config/config.txt
fi

exec perl /app/homewizard-p1-mqtt.pl "$@"
