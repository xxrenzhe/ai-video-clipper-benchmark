#!/usr/bin/env bash
# MIT License — https://github.com/xxrenzhe/ai-video-clipper-benchmark
# Convert a 16:9 Twitch VOD or gaming highlight into 9:16 vertical clips without
# cutting off HUD elements, kill feeds, minimaps, or facecams.
#
# Modes:
#   facecam-split  Top 40% facecam (1080x768) + bottom 60% gameplay (1080x1152)
#   title-bar      Full 16:9 frame preserved in center with dark hook/caption bands
#   blur-fill      Full 16:9 frame centered over a blurred 9:16 background
#
# Example (optional range download from a 4-hour Twitch VOD without pulling the whole file):
#   yt-dlp --download-sections "*01:12:30-01:13:15" -f "bestvideo[height<=1080]+bestaudio/best" \
#     -o vod_slice.mp4 "https://www.twitch.tv/videos/XXXXXXXXXX"
#   ./twitch_facecam_split.sh vod_slice.mp4 out_split.mp4 facecam-split 0:0:420:280

set -euo pipefail

INPUT="${1:?Usage: $0 input.mp4 output.mp4 [facecam-split|title-bar|blur-fill] [cam_x:cam_y:cam_w:cam_h]}"
OUTPUT="${2:?Usage: $0 input.mp4 output.mp4 [facecam-split|title-bar|blur-fill] [cam_x:cam_y:cam_w:cam_h]}"
MODE="${3:-title-bar}"
CAM_BOX="${4:-0:0:420:280}"

case "$MODE" in
  facecam-split)
    IFS=':' read -r CX CY CW CH <<< "$CAM_BOX"
    ffmpeg -y -i "$INPUT" \
      -filter_complex "\
        [0:v]crop=${CW}:${CH}:${CX}:${CY},scale=1080:768:force_original_aspect_ratio=increase,crop=1080:768[cam]; \
        [0:v]scale=1080:1152:force_original_aspect_ratio=increase,crop=1080:1152[game]; \
        [cam][game]vstack=inputs=2[v]" \
      -map "[v]" -map "0:a?" \
      -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
      -c:a aac -b:a 160k -movflags +faststart \
      "$OUTPUT"
    ;;
  title-bar)
    ffmpeg -y -i "$INPUT" \
      -vf "scale=1080:-2,pad=1080:1920:(ow-iw)/2:(oh-ih)/2:color=#0f0f12" \
      -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
      -c:a aac -b:a 160k -movflags +faststart \
      "$OUTPUT"
    ;;
  blur-fill)
    ffmpeg -y -i "$INPUT" \
      -filter_complex "\
        [0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=24:6[bg]; \
        [0:v]scale=1080:-2[fg]; \
        [bg][fg]overlay=(W-w)/2:(H-h)/2[v]" \
      -map "[v]" -map "0:a?" \
      -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
      -c:a aac -b:a 160k -movflags +faststart \
      "$OUTPUT"
    ;;
  *)
    echo "Unknown mode: $MODE (use facecam-split | title-bar | blur-fill)" >&2
    exit 1
    ;;
esac
