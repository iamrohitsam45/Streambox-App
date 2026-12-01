#!/usr/bin/env bash
set -euo pipefail
if ! command -v ffmpeg >/dev/null; then
  echo "FFmpeg is required. Install it, then rerun this script." >&2
  exit 1
fi
input="${1:?Usage: transcode-video.sh /path/to/licensed-source.mp4}"
out="${2:-StreamBox/Resources/DemoContent/hls}"
mkdir -p "$out"
ffmpeg -i "$input" -filter_complex '[0:v]split=2[v1][v2];[v1]scale=w=640:h=-2[v360];[v2]scale=w=1280:h=-2[v720]' \
  -map '[v360]' -map 0:a? -map '[v720]' -map 0:a? -c:v h264 -c:a aac -g 48 -sc_threshold 0 \
  -b:v:0 800k -b:v:1 2500k -b:a 128k -f hls -hls_time 6 -hls_playlist_type vod \
  -master_pl_name master.m3u8 -var_stream_map 'v:0,a:0 v:1,a:1' "$out/variant_%v.m3u8"
echo "Generated HLS manifest: $out/master.m3u8"
