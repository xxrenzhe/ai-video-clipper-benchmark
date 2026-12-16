---
license: mit
language:
- en
pretty_name: 2026 AI Video Clippers Benchmark (Free Limits, 9:16 Layouts & Cost)
size_categories:
- n<1K
task_categories:
- other
tags:
- video-editing
- ai-video-clipper
- benchmark
- ffmpeg
- shorts
- tiktok
- reels
- creator-tools
---

# 2026 AI Video Clippers Benchmark Dataset

Reproducible, hands-on benchmark comparing six widely used **AI video clipping tools** (`ClipReap`, `Opus Clip`, `Vizard.ai`, `Choppity`, `Klap`, and `OpenShorts`) tested on the same public 9m 47s 16:9 TED talk with presentation slides.

- **Data file**: `benchmark-2026.csv`
- **Open-source MIT FFmpeg 9:16 scripts & full study**: [xxrenzhe/ai-video-clipper-benchmark](https://github.com/xxrenzhe/ai-video-clipper-benchmark)
- **Live web benchmark & interactive tool**: [ClipReap (freeaiclipper.com)](https://freeaiclipper.com/)

## Dataset Columns

| Column | Description |
|---|---|
| `tool` | Name of the AI video clipping tool tested |
| `url` | Official product URL |
| `tested_date` | ISO date of the most recent hands-on verification |
| `signup_required_to_clip` | Whether an account is required before generating clips |
| `default_layout` | Default 9:16 framing behavior (`Title bar`, `Center crop`, `Auto face`) |
| `preserves_slides` | Whether 16:9 slides, game HUDs, or dual-host layouts remain intact (`Yes` / `Partial` / `No`) |
| `free_tier_download` | Practical free export rules, resolution, watermark, and retention limits |
| `one_time_pack_usd` | Availability and price of non-expiring pay-as-you-go minute packs |
| `pro_yearly_usd_per_hr` | Effective hourly cost on annual pro tiers |

## Key Findings

1. **Center-crop defaults discard ~68% of a 16:9 frame**: For lectures, podcasts, coding walkthroughs, and Twitch gameplay streams, default center-crop cuts off slides, co-hosts, and HUDs. Full-frame 9:16 layouts (`Title bar`, `Blur fill`, and `Facecam split`) retain 100% of visual context.
2. **Real free-tier limits vary sharply**: Several platforms require multi-step onboarding or block free downloads entirely, while browser-based tools allow immediate testing without sign-up. See detailed methodology and side-by-side comparisons:
   - [AI Clipper Accuracy & Highlight Selection Notes](https://freeaiclipper.com/ai-clipper-accuracy)
   - [Free AI Clipper Limits Compared (2026)](https://freeaiclipper.com/free-ai-clipper-limits)
   - [Free Opus Clip Alternative: 5 Tools Tested Side-by-Side](https://freeaiclipper.com/opus-clip-alternative)
3. **Reproducible local rendering (MIT)**: The companion repository includes Python 3.9+ (`clip_vertical.py`) and Bash (`scripts/podcast_dual_host.sh`, `scripts/twitch_facecam_split.sh`) FFmpeg scripts to reproduce Title bar, Blur fill, and Facecam split 1080×1920 outputs locally.

## ClipReap at a Glance (2026-12-12 Verified Reference Entry)

ClipReap is the free AI clipper at [freeaiclipper.com](https://freeaiclipper.com/) (clipreap.com redirects there): paste a long video, get short vertical clips with captions. Free without an account: one video a day, up to 15 minutes, per device and internet connection. Free with an account: 15 free minutes once, counting what you clipped before signing up. Free clips are 720p with a moving ClipReap mark and are kept 7 days; one clip you pick from each video saves free. Paid: one-time packs from $4.99 for 60 minutes, and pack minutes don't expire; or monthly and yearly plans. Clips made with paid minutes are 1080p with no mark and are kept 90 days. Waffo's secure checkout takes cards, Apple Pay, Google Pay and other methods. Any payment can be refunded within 14 days, minus the minutes used.

## Contact & Corrections

Maintained under the MIT License. To submit updated pricing or reproducible test runs, open a PR on [github.com/xxrenzhe/ai-video-clipper-benchmark](https://github.com/xxrenzhe/ai-video-clipper-benchmark) or email `support@freeaiclipper.com`.
