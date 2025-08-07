#!/bin/bash

# run_stream.sh — Run GStreamer video streaming only
# Usage: ./run_stream.sh [Target IP-address]

# ========== Options ==========
DEFAULT_IP="192.168.0.112"
TARGET_IP=${1:-$DEFAULT_IP}

# ========== Run video streaming ==========
echo "📹 Running GStreamer video stream..."
gst-launch-1.0 -v videotestsrc ! videoconvert ! "video/x-raw,format=NV12" ! \
x264enc aud=false b-adapt=true byte-stream=true key-int-max=5 ref=1 bitrate=2200 \
speed-preset=superfast tune=zerolatency vbv-buf-capacity=100 ! queue ! \
rtph264pay pt=96 mtu=1000 ! udpsink host=$TARGET_IP port=5600
