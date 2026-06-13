#!/bin/bash
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
DRUID_DIR="$HOME/Documents/Development/DevStack/metatron-stack/druid-2021.2"
cd "$DRUID_DIR" || exit
nohup ./start-single.sh > druid_startup.log 2>&1 &
echo "Druid started in the background."
