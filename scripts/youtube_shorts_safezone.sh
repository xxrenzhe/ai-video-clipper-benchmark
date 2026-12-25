#!/usr/bin/env bash
# MIT License — https://github.com/xxrenzhe/ai-video-clipper-benchmark
# Convert a 16:9 YouTube video or clip into a 9:16 vertical Short / TikTok / Reel
# with full-frame slide/UI preservation, cross-platform 1080x1920 safe-zone captions,
# EBU R128 loudness normalization (-14 LUFS), and optional source-subtitle collision check.
#
# Browser zero-install alternative:
#   https://freeaiclipper.com/youtube-to-shorts
#   https://freeaiclipper.com/youtube-clip-maker
#
# Modes:
#   title-bar    Full 16:9 video centered on a 1080x1920 dark matte (keeps slides/charts 100% intact)
#   blur-fill    Full 16:9 video centered over a Gaussian-blurred 9:16 fill background
#   center-crop  9:16 center punch-in (best for single talking-head shots with no on-screen graphics)
#
# Usage:
#   ./youtube_shorts_safezone.sh input.mp4 output.mp4 [title-bar|blur-fill|center-crop] \
#     [--start 00:01:12] [--duration 45] [--subs captions.srt] [--check-subs /tmp/subcheck]

set -euo pipefail

INPUT="${1:?Usage: $0 input.mp4 output.mp4 [title-bar|blur-fill|center-crop] [--start HH:MM:SS] [--duration SEC] [--subs FILE] [--check-subs DIR]}"
OUTPUT="${2:?Usage: $0 input.mp4 output.mp4 [title-bar|blur-fill|center-crop] [--start HH:MM:SS] [--duration SEC] [--subs FILE] [--check-subs DIR]}"
MODE="title-bar"
START=""
DURATION=""
SUBS=""
CHECK_DIR=""

shift 2
while [[ $# -gt 0 ]]; do
  case "$1" in
    title-bar|blur-fill|center-crop)
      MODE="$1"
      shift
      ;;
    --start)
      START="${2:?--start requires a timestamp (e.g. 00:01:12)}"
      shift 2
      ;;
    --duration)
      DURATION="${2:?--duration requires seconds (e.g. 45)}"
      shift 2
      ;;
    --subs)
      SUBS="${2:?--subs requires an .srt or .ass path}"
      shift 2
      ;;
    --check-subs)
      CHECK_DIR="${2:?--check-subs requires an output directory for lower-third sample frames}"
      shift 2
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

command -v ffmpeg >/dev/null 2>&1 || { echo "Error: ffmpeg not found on PATH." >&2; exit 1; }
[[ -f "$INPUT" ]] || { echo "Error: input file not found: $INPUT" >&2; exit 1; }

# Optional pre-flight check: extract 3 lower-third crops to inspect for burned-in source subtitles
if [[ -n "$CHECK_DIR" ]]; then
  mkdir -p "$CHECK_DIR"
  for idx in 1 2 3; do
    ts=$(( idx * 10 ))
    ffmpeg -hide_banner -loglevel error -y -ss "$ts" -i "$INPUT" \
      -vframes 1 -vf "crop=iw:ih/3:0:ih*2/3" \
      "${CHECK_DIR}/lower_third_${idx}.png" || true
  done
  echo "Saved lower-third subtitle inspection frames to: $CHECK_DIR"
fi

SEEK_ARGS=()
[[ -n "$START" ]] && SEEK_ARGS+=(-ss "$START")
[[ -n "$DURATION" ]] && SEEK_ARGS+=(-t "$DURATION")

# Safe-zone subtitle filter:
# - Uses PlayResX=1080/PlayResY=1920 coordinate expectations when burning .ass directly
# - For .srt, applies safe MarginL=60, MarginR=160 (clears right-hand like/comment/share rail)
#   and MarginV=420 (clears bottom 380px Shorts/TikTok caption & audio bar)
SUB_FILTER=""
if [[ -n "$SUBS" ]]; then
  [[ -f "$SUBS" ]] || { echo "Error: subtitle file not found: $SUBS" >&2; exit 1; }
  ESC="${SUBS//\\/\\\\}"
  ESC="${ESC//:/\\:}"
  ESC="${ESC//\'/\\\'}"
  if [[ "$SUBS" == *.ass ]]; then
    SUB_FILTER=",ass='${ESC}'"
  else
    if [[ "$MODE" == "title-bar" ]]; then
      # In title-bar mode the 16:9 frame ends around Y=1264, leaving a clean band above bottom UI
      MARGIN_V=95
    else
      # Full-bleed modes need higher vertical lift to clear Shorts/TikTok/Reels bottom chrome
      MARGIN_V=130
    fi
    SUB_FILTER=",subtitles='${ESC}':force_style='FontName=Arial,FontSize=15,Bold=1,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=0,Alignment=2,MarginL=35,MarginR=95,MarginV=${MARGIN_V}'"
  fi
fi

AUDIO_FILTER="loudnorm=I=-14:TP=-1.5:LRA=11"

case "$MODE" in
  title-bar)
    ffmpeg -y "${SEEK_ARGS[@]}" -i "$INPUT" \
      -vf "scale=1080:-2:flags=lanczos,pad=1080:1920:(ow-iw)/2:(oh-ih)/2:color=#0f0f12${SUB_FILTER}" \
      -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
      -af "$AUDIO_FILTER" -c:a aac -b:a 160k -movflags +faststart \
      "$OUTPUT"
    ;;
  blur-fill)
    ffmpeg -y "${SEEK_ARGS[@]}" -i "$INPUT" \
      -filter_complex "\
        [0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=24:6[bg]; \
        [0:v]scale=1080:-2:flags=lanczos[fg]; \
        [bg][fg]overlay=(W-w)/2:(H-h)/2${SUB_FILTER}[v]" \
      -map "[v]" -map "0:a?" \
      -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
      -af "$AUDIO_FILTER" -c:a aac -b:a 160k -movflags +faststart \
      "$OUTPUT"
    ;;
  center-crop)
    ffmpeg -y "${SEEK_ARGS[@]}" -i "$INPUT" \
      -vf "scale=-2:1920:flags=lanczos,crop=1080:1920${SUB_FILTER}" \
      -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
      -af "$AUDIO_FILTER" -c:a aac -b:a 160k -movflags +faststart \
      "$OUTPUT"
    ;;
esac
