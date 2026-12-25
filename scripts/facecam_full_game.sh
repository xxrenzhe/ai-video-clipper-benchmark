#!/usr/bin/env bash
# MIT License — https://github.com/xxrenzhe/ai-video-clipper-benchmark
# "Facecam + Full Game" 9:16 vertical layout for Twitch, Kick, and YouTube gameplay clips.
#
# Unlike standard Facecam Split (which crops ~47% off the left and right edges of a 16:9 game
# to fill the bottom 1080x1152 box), this layout keeps 100% of the 16:9 gameplay frame intact
# — preserving corner minimaps, scoreboards, kill feeds, and boost/health meters:
#
#   Top 40%    (Y=0..767,    1080x768)  : Cropped webcam/facecam box
#   Middle band(Y=768..1000, 1080x232)  : Clean caption band (never overlaps gameplay)
#   Bottom area(Y=1000..1608, 1080x608) : Full uncropped 16:9 gameplay over blurred backdrop
#   Bottom 312px(Y=1608..1920)          : Safe clearance for Shorts/TikTok/Reels UI chrome
#
# Browser zero-install version (supports both Facecam split and Facecam + full game):
#   https://freeaiclipper.com/ai-gaming-clip-maker
#   https://freeaiclipper.com/twitch-clip-maker
#
# Usage:
#   ./facecam_full_game.sh input.mp4 output.mp4 [cam_x:cam_y:cam_w:cam_h] [--subs captions.srt]

set -euo pipefail

INPUT="${1:?Usage: $0 input.mp4 output.mp4 [cam_x:cam_y:cam_w:cam_h] [--subs captions.srt]}"
OUTPUT="${2:?Usage: $0 input.mp4 output.mp4 [cam_x:cam_y:cam_w:cam_h] [--subs captions.srt]}"
CAM_BOX="0:0:420:280"
SUBS=""

shift 2
while [[ $# -gt 0 ]]; do
  case "$1" in
    --subs)
      SUBS="${2:?--subs requires a path to an .srt or .ass file}"
      shift 2
      ;;
    *:*:*:*)
      CAM_BOX="$1"
      shift
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

command -v ffmpeg >/dev/null 2>&1 || { echo "Error: ffmpeg not found on PATH." >&2; exit 1; }
[[ -f "$INPUT" ]] || { echo "Error: input file not found: $INPUT" >&2; exit 1; }

IFS=':' read -r CX CY CW CH <<< "$CAM_BOX"

# Place captions in the dedicated middle band between facecam (Y=768) and full gameplay (Y=1000)
SUB_FILTER=""
if [[ -n "$SUBS" ]]; then
  [[ -f "$SUBS" ]] || { echo "Error: subtitle file not found: $SUBS" >&2; exit 1; }
  ESC="${SUBS//\\/\\\\}"
  ESC="${ESC//:/\\:}"
  ESC="${ESC//\'/\\\'}"
  if [[ "$SUBS" == *.ass ]]; then
    SUB_FILTER=",ass='${ESC}'"
  else
    # Alignment=5 (middle-center) / MarginV offsets caption neatly into the Y=780..980 gap
    SUB_FILTER=",subtitles='${ESC}':force_style='FontName=Arial,FontSize=16,Bold=1,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=0,Alignment=8,MarginL=40,MarginR=90,MarginV=122'"
  fi
fi

ffmpeg -y -i "$INPUT" \
  -filter_complex "\
    [0:v]crop=${CW}:${CH}:${CX}:${CY},scale=1080:768:force_original_aspect_ratio=increase,crop=1080:768[cam]; \
    [0:v]scale=1080:1152:force_original_aspect_ratio=increase,crop=1080:1152,boxblur=24:6,eq=brightness=-0.12[bg]; \
    [0:v]scale=1080:608:force_original_aspect_ratio=decrease,pad=1080:608:(ow-iw)/2:(oh-ih)/2:color=#0f0f12[game]; \
    [bg][game]overlay=0:232[bottom]; \
    [cam][bottom]vstack=inputs=2${SUB_FILTER}[v]" \
  -map "[v]" -map "0:a?" \
  -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
  -af "loudnorm=I=-14:TP=-1.5:LRA=11" -c:a aac -b:a 160k -movflags +faststart \
  "$OUTPUT"
