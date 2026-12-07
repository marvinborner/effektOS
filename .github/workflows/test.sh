#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/../.."

image=${IMAGE:-image.hdd}
delay=${DELAY:-5}
output=${OUTPUT:-out/test}
reference=.github/workflows/reference.png

mkdir -p "$output"
rm -f "$output/screenshot.ppm" "$output/screenshot.png" "$output/diff.png"

{
	sleep "$delay"
	echo "screendump $output/screenshot.ppm"
	echo quit
} | qemu-system-x86_64 -accel kvm -accel tcg -M q35 -m 2G -drive format=raw,file="$image" -vga std \
	-display none -serial file:"$output/serial.log" -monitor stdio >/dev/null

magick "$output/screenshot.ppm" "$output/screenshot.png"

if [[ ${UPDATE:-0} == 1 ]]; then
	cp "$output/screenshot.png" "$reference"
	echo "updated $reference"
	exit 0
fi

if pixels=$(magick compare -metric AE "$reference" "$output/screenshot.png" "$output/diff.png" 2>&1); then
	echo "screenshot matches $reference"
else
	echo "screenshot differs from $reference: $pixels pixels"
	exit 1
fi
