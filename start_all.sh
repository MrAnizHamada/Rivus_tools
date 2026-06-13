#!/bin/bash
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
DRUID_DIR="$HOME/Documents/Development/DevStack/metatron-stack/druid-2021.2"
METATRON_DIR="$HOME/Documents/Development/DevStack/metatron-stack/metatron-discovery/discovery-distribution/target/metatron-discovery-2021.3-SNAPSHOT-20260421175643-bin/metatron-discovery-2021.3-SNAPSHOT-20260421175643"

echo "Starting Druid..."
cd "$DRUID_DIR" || exit
nohup ./start-single.sh > druid_startup.log 2>&1 &

echo "Waiting 10 seconds for Druid to initialize..."
sleep 10

echo "Starting Metatron Discovery..."
cd "$METATRON_DIR" || exit
./bin/metatron.sh start

echo "Both services are running!"
