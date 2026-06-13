#!/bin/bash
echo "Stopping Data Formulator..."

# Kill the backend Python process
pkill -f "data_formulator --dev"

# Kill the frontend Vite and Yarn processes
pkill -f "vite"
pkill -f "yarn start"

echo "Data Formulator stopped!"
