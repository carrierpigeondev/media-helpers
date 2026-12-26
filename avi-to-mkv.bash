#!/bin/bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <input .avi>"
	exit 1
fi

AVI="$1"
MKV="${AVI%.*}.mkv"

ffmpeg -i "$AVI" \
	-c:v ffv1 \
	-level 3 \
	-c:a flac \
	"$MKV"
