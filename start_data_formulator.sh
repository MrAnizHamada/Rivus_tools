#!/bin/bash
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
DF_DIR="$HOME/Documents/Development/DevStack/data-formulator-dev"
cd "$DF_DIR" || exit

echo "Starting Data Formulator Backend..."
# We use 'uv run' here so it automatically uses the correct .venv!
nohup uv run data_formulator --dev > backend.log 2>&1 &

echo "Starting Data Formulator Frontend..."
nohup yarn start > frontend.log 2>&1 &

echo "Data Formulator is running in the background!"
echo "-> UI available at: http://localhost:5173"