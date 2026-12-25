#!/usr/bin/env python3
"""Lightweight 16:9 -> 9:16 vertical video clipper powered by FFmpeg.

Supports three layout modes used in the 2026 AI Video Clippers Benchmark:
  - title : Full 16:9 video centered on a 1080x1920 matte canvas (preserves slides/HUD)
  - blur  : Full 16:9 video overlaid on a blurred, scaled 1080x1920 background
  - crop  : Center 9:16 punch-in crop (best for single talking-head videos)

Hosted browser version with AI highlight selection & captions: https://freeaiclipper.com/
"""
from __future__ import annotations

import argparse
import shutil
import subprocess
import sys
from typing import Optional


def build_filter(layout: str, srt_path: Optional[str]) -> str:
    if layout == "title":
        vf = (
            "scale=1080:-2:flags=lanczos,"
            "pad=1080:1920:(ow-iw)/2:(oh-ih)/2:color=#0f0f12"
        )
    elif layout == "blur":
        vf = (
            "split[bg][fg];"
            "[bg]scale=1080:1920:force_original_aspect_ratio=increase,"
            "crop=1080:1920,boxblur=24:4[bg2];"
            "[fg]scale=1080:-2:flags=lanczos[fg2];"
            "[bg2][fg2]overlay=(W-w)/2:(H-h)/2"
        )
    elif layout == "crop":
        vf = "scale=-2:1920:flags=lanczos,crop=1080:1920"
    else:
        raise ValueError(f"Unsupported layout: {layout}")

    if srt_path:
        esc = srt_path.replace("\\", "\\\\").replace(":", "\\:").replace("'", "\\'")
        sub = (
            f"subtitles='{esc}':force_style="
            "'FontName=Arial,FontSize=14,PrimaryColour=&H00FFFFFF,"
            "OutlineColour=&H00000000,BorderStyle=1,Outline=2,Alignment=2,MarginV=120'"
        )
        if layout == "blur":
            vf = f"{vf}[outv];[outv]{sub}"
        else:
            vf = f"{vf},{sub}"
    return vf


def main() -> int:
    parser = argparse.ArgumentParser(description="Convert 16:9 video segments to 9:16 vertical clips.")
    parser.add_argument("input", help="Source video file")
    parser.add_argument("output", help="Output MP4 file")
    parser.add_argument("--start", default="00:00:00", help="Start timestamp (HH:MM:SS or seconds)")
    parser.add_argument("--duration", type=float, default=45.0, help="Clip duration in seconds")
    parser.add_argument("--layout", choices=["title", "blur", "crop"], default="title", help="Vertical layout mode")
    parser.add_argument("--srt", default=None, help="Optional SRT subtitle file to burn in")
    args = parser.parse_args()

    if not shutil.which("ffmpeg"):
        print("Error: ffmpeg is not installed or not on PATH.", file=sys.stderr)
        return 1

    vf = build_filter(args.layout, args.srt)
    cmd = ["ffmpeg", "-y", "-ss", str(args.start), "-t", str(args.duration), "-i", args.input]
    if args.layout == "blur":
        cmd += ["-filter_complex", vf]
    else:
        cmd += ["-vf", vf]
    cmd += [
        "-c:v", "libx264", "-preset", "veryfast", "-crf", "22", "-pix_fmt", "yuv420p",
        "-c:a", "aac", "-b:a", "128k", "-movflags", "+faststart", args.output
    ]
    print("Running:", " ".join(cmd))
    return subprocess.call(cmd)


if __name__ == "__main__":
    raise SystemExit(main())
