#!/usr/bin/env bash
# MIT License — https://github.com/xxrenzhe/ai-video-clipper-benchmark
# Convert a 16:9 two-host podcast video into a 9:16 vertical short with BOTH hosts visible,
# optional safe-zone SRT/ASS subtitle burn-in, plus EBU R128 loudness normalization
# (-14 LUFS for YouTube Shorts / TikTok / Instagram Reels).
#
# Modes:
#   stacked-hosts   Left half of 16:9 stacked over right half (1080x960 + 1080x960)
#   title-bar       Full 16:9 studio desk preserved in center with top hook & bottom caption bands
#   blur-fill       Full 16:9 studio desk centered over Gaussian-blurred vertical background
#
# Usage:
#   ./podcast_dual_host.sh episode_clip.mp4 podcast_vertical.mp4 [stacked-hosts|title-bar|blur-fill] [--subs captions.srt]

set -euo pipefail

INPUT="${1:?Usage: $0 input.mp4 output.mp4 [stacked-hosts|title-bar|blur-fill] [--subs captions.srt]}"
OUTPUT="${2:?Usage: $0 input.mp4 output.mp4 [stacked-hosts|title-bar|blur-fill] [--subs captions.srt]}"
MODE="stacked-hosts"
SUBS=""

shift 2
while [[ $# -gt 0 ]]; do
  case "$1" in
    --subs)
      SUBS="${2:?--subs requires a path to an .srt or .ass file}"
      shift 2
      ;;
    stacked-hosts|title-bar|blur-fill)
      MODE="$1"
      shift
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

AUDIO_FILTER="loudnorm=I=-14:TP=-1.5:LRA=11"

# Build optional safe-zone subtitle filter (keeps captions above TikTok/Shorts UI chrome)
SUB_FILTER=""
if [[ -n "$SUBS" ]]; then
  if [[ ! -f "$SUBS" ]]; then
    echo "Subtitle file not found: $SUBS" >&2
    exit 1
  fi
  # Escape characters meaningful to FFmpeg's filtergraph parser
  ESCAPED_SUBS="${SUBS//\\/\\\\}"
  ESCAPED_SUBS="${ESCAPED_SUBS//:/\\:}"
  ESCAPED_SUBS="${ESCAPED_SUBS//\'/\\\'}"
  if [[ "$MODE" == "title-bar" ]]; then
    # Bottom band below centered 16:9 desk frame, above mobile UI overlay
    MARGIN_V=90
  else
    # Full-bleed vertical video: lift above bottom 380px Shorts/TikTok safe zone
    MARGIN_V=125
  fi
  SUB_FILTER=",subtitles='${ESCAPED_SUBS}':force_style='FontName=Arial,FontSize=16,Bold=1,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=0,Alignment=2,MarginL=40,MarginR=90,MarginV=${MARGIN_V}'"
fi

case "$MODE" in
  stacked-hosts)
    ffmpeg -y -i "$INPUT" \
      -filter_complex "\
        [0:v]crop=iw/2:ih:0:0,scale=1080:960:force_original_aspect_ratio=increase,crop=1080:960[left]; \
        [0:v]crop=iw/2:ih:iw/2:0,scale=1080:960:force_original_aspect_ratio=increase,crop=1080:960[right]; \
        [left][right]vstack=inputs=2${SUB_FILTER}[v]" \
      -map "[v]" -map "0:a?" \
      -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
      -af "$AUDIO_FILTER" -c:a aac -b:a 160k -movflags +faststart \
      "$OUTPUT"
    ;;
  title-bar)
    ffmpeg -y -i "$INPUT" \
      -vf "scale=1080:-2,pad=1080:1920:(ow-iw)/2:(oh-ih)/2:color=#0f0f12${SUB_FILTER}" \
      -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
      -af "$AUDIO_FILTER" -c:a aac -b:a 160k -movflags +faststart \
      "$OUTPUT"
    ;;
  blur-fill)
    ffmpeg -y -i "$INPUT" \
      -filter_complex "\
        [0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=24:6[bg]; \
        [0:v]scale=1080:-2[fg]; \
        [bg][fg]overlay=(W-w)/2:(H-h)/2${SUB_FILTER}[v]" \
      -map "[v]" -map "0:a?" \
      -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
      -af "$AUDIO_FILTER" -c:a aac -b:a 160k -movflags +faststart \
      "$OUTPUT"
    ;;
  *)
    echo "Unknown mode: $MODE (use stacked-hosts | title-bar | blur-fill)" >&2
    exit 1
    ;;
esac
