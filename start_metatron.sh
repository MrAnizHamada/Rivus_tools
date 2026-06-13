#!/bin/bash
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
METATRON_DIR="$HOME/Documents/Development/DevStack/metatron-stack/metatron-discovery/discovery-distribution/target/metatron-discovery-2021.3-SNAPSHOT-20260421175643-bin/metatron-discovery-2021.3-SNAPSHOT-20260421175643"
cd "$METATRON_DIR" || exit
./bin/metatron.sh start
echo "Metatron Discovery started."
