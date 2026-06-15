#!/usr/bin/env bash
# Simple demo recording helper using ffmpeg. Linux/macOS users may need to
# adjust the input device parameters (x11grab for Linux X11, avfoundation for macOS).

DURATION=${1:-30}
OUTPUT=${2:-demo.mp4}

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "ffmpeg not found. Install ffmpeg and try again." >&2
  exit 1
fi

echo "Recording demo for $DURATION seconds to $OUTPUT"

if [[ "$OSTYPE" == "darwin"* ]]; then
  # macOS: use avfoundation (screen capture requires permissions; may prefer QuickTime)
  echo "Detected macOS: using avfoundation for webcam and screencapture via -f avfoundation may vary." 
  ffmpeg -y -f avfoundation -framerate 30 -i "0:0" -t "$DURATION" -c:v libx264 -preset veryfast -crf 23 "$OUTPUT"
else
  # Default: try X11 screen capture and a V4L2 camera device (Linux)
  if [ -z "$DISPLAY" ]; then
    echo "No X11 display detected; adjust this script for Wayland or macOS." >&2
  fi
  SCREEN_OPT="-f x11grab -framerate 30 -i $DISPLAY"
  CAM_OPT="-f v4l2 -i /dev/video0"
  ffmpeg -y $SCREEN_OPT $CAM_OPT -t "$DURATION" -c:v libx264 -preset veryfast -crf 23 "$OUTPUT"
fi

echo "Recording complete: $OUTPUT"
