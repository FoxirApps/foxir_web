#!/usr/bin/env bash

set -euo pipefail

project_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_dir="$project_root/web/images"
output_dir="$source_dir/optimized"

if ! command -v cwebp >/dev/null 2>&1; then
  echo "cwebp is required. Install it with: brew install webp" >&2
  exit 1
fi

mkdir -p "$output_dir"

encode() {
  local source_name="$1"
  local output_name="$2"
  local width="$3"

  cwebp \
    -quiet \
    -q 84 \
    -alpha_q 100 \
    -m 6 \
    -metadata none \
    -resize "$width" 0 \
    "$source_dir/$source_name" \
    -o "$output_dir/$output_name"
}

encode_lossless() {
  local source_name="$1"
  local output_name="$2"
  local width="$3"

  cwebp \
    -quiet \
    -lossless \
    -m 6 \
    -metadata none \
    -resize "$width" 0 \
    "$source_dir/$source_name" \
    -o "$output_dir/$output_name"
}

# Better Today
encode bettertoday-home.png bettertoday-home-420.webp 420
encode bettertoday-home.png bettertoday-home-840.webp 840
encode bettertoday-emblem.png bettertoday-emblem-960.webp 960
encode bettertoday-emblem.png bettertoday-emblem-1900.webp 1900
encode bettertoday-year-wall.png bettertoday-year-wall-1300.webp 1300
encode bettertoday-year-wall.png bettertoday-year-wall-2600.webp 2600
encode bettertoday-masterpiece.png bettertoday-masterpiece-520.webp 520
encode bettertoday-masterpiece.png bettertoday-masterpiece-900.webp 900
encode bettertoday-analytics.png bettertoday-analytics-960.webp 960
encode bettertoday-analytics.png bettertoday-analytics-1900.webp 1900
encode bettertoday-letters.png bettertoday-letters-960.webp 960
encode bettertoday-letters.png bettertoday-letters-1900.webp 1900
encode bettertoday-icon.png bettertoday-icon-96.webp 96
encode bettertoday-icon.png bettertoday-icon-320.webp 320

# Paximus
encode land_1.png paximus-hero-a-320.webp 320
encode land_1.png paximus-hero-a-640.webp 640
encode land_2.png paximus-hero-b-320.webp 320
encode land_2.png paximus-hero-b-640.webp 640
encode feat1.png paximus-feature-snap-640.webp 640
encode feat1.png paximus-feature-snap-1280.webp 1280
encode paximus-feature-calm-routines.png paximus-feature-routines-640.webp 640
encode paximus-feature-calm-routines.png paximus-feature-routines-1280.webp 1280
encode paximus-feature-history.png paximus-feature-history-640.webp 640
encode paximus-feature-history.png paximus-feature-history-1280.webp 1280
encode feat_mood.png paximus-feature-mood-640.webp 640
encode feat_mood.png paximus-feature-mood-1280.webp 1280
encode paximus-feature-notes.png paximus-feature-notes-640.webp 640
encode paximus-feature-notes.png paximus-feature-notes-1280.webp 1280
encode paximus-feature-meditation.png paximus-feature-meditation-640.webp 640
encode paximus-feature-meditation.png paximus-feature-meditation-1280.webp 1280

echo "Optimized images written to $output_dir"
