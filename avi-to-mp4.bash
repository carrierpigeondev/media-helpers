#!/bin/bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
	echo "Usage: $0 <input .avi>"
	exit 1
fi

AVI="$1"
MP4="${AVI%.*}.mp4"

ffmpeg -i "$AVI" \
	-vf "bwdif=mode=send_field" \
	-c:v libx264 \
	-preset slow \
	-crf 18 \
	-pix_fmt yuv420p \
	-c:a aac \
	-b:a 256k \
	"$MP4"
