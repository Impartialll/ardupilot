#!/bin/bash

# run_simulator.sh — Run ArduPilot SITL only
# Usage: ./run_simulator.sh [QGroundControl IP-address]

# ========== Options ==========
DEFAULT_IP="192.168.0.112"
TARGET_IP=${1:-$DEFAULT_IP}

# ========== Activate Python venv ==========
VENV_PATH=~/venv-ardupilot

if [ -d "$VENV_PATH" ]; then
  echo "🐍 Activating virtual environment from $VENV_PATH"
  source "$VENV_PATH/bin/activate"
else
  echo "❌ Virtual environment $VENV_PATH not found. Exiting."
  exit 1
fi

# ========== Change to sim_vehicle.py directory ==========
cd ~/ardupilot/Tools/autotest || {
  echo "❌ Could not find ~/ardupilot/Tools/autotest"
  exit 1
}

# ========== Run SITL ==========
echo "🚁 Running ArduCopter SITL..."
./sim_vehicle.py -v ArduCopter -f quad --out=udp:$TARGET_IP:14550

# ========== On exit ==========
echo "🛑 Stopping SITL and deactivating virtual environment..."
deactivate
cd ~/ardupilot/