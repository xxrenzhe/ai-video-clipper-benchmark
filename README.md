# 2026 AI Video Clippers Benchmark & FFmpeg Vertical Clipping Toolkit

[![Live Hosted Tool](https://img.shields.io/badge/Free_Online_Tool-freeaiclipper.com-ff6a1f)](https://freeaiclipper.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Reproducible benchmark comparing popular **AI video clipping tools** on the same long-form YouTube talk (9m 47s TED talk), plus a lightweight open-source Python + FFmpeg script (`clip_vertical.py`) to turn 16:9 videos into 9:16 vertical Shorts/TikTok/Reels without cropping out slides or gameplay.

> **Looking for a zero-setup browser version?** Try [ClipReap (Free AI Clipper)](https://freeaiclipper.com/) — paste a YouTube or Twitch link and get vertical clips with captions (free without sign-up). Full methodology and screenshots: [Opus Clip Alternative Benchmark](https://freeaiclipper.com/opus-clip-alternative) · [Free AI Clipper Limits Compared (2026)](https://freeaiclipper.com/free-ai-clipper-limits) · [AI Clipper Accuracy Notes](https://freeaiclipper.com/ai-clipper-accuracy).

---

## 1. 2026 Benchmark Summary (Same 9:47 TED Talk)

All tools were tested on the same public 9:47 TED talk (16:9 with presentation slides) in late November 2026. Data is also available in machine-readable format in [`benchmark-2026.csv`](benchmark-2026.csv).

| Tool | Sign-up Required to Clip? | Default 9:16 Layout | Preserves Slides / Screen? | Free Tier Download | Lowest One-Time Pack | Pro Yearly Effective Rate |
|---|---|---|---|---|---|---|
| **[ClipReap (Free AI Clipper)](https://freeaiclipper.com/)** | **No** (1 free video/day, up to 15 min) | Title bar (full 16:9 frame) | **Yes** (3 layouts: Title bar, Blur fill, Center crop) | One clip you pick saves free (720p, moving mark, kept 7d) | **$4.99 (60 min)** / $9.90 (180 min) | **$1.38 / hr** ($132/yr, 5,760 min) |
| **Opus Clip** | Yes (+ 5-step onboarding) | Center crop / active speaker | Partial (crops slide edges) | 60 credits/mo (watermark, 3-day expiry) | Subscription only ($15/mo+) | ~$2.90 / hr |
| **Vizard.ai** | No (account to save after 24h) | Center crop | Partial | 60 min/mo (corner watermark) | Subscription only | Subscription only |
| **Choppity** | Yes | Auto face / crop | Partial | Limited trial | Subscription only ($16.80/mo+) | ~$8.00 / hr |
| **Klap** | Yes | Center crop | No (cropped half of TED slides) | **No** (upgrade required to download) | Subscription only ($29/mo+) | Subscription only |
| **OpenShorts** | Yes (cloud) / Self-host MIT | Center crop | Partial | 20 min/mo (first video 60m, watermark) | $9 (60 min) | $10/mo+ |

### Key Takeaways for Creators & Clippers
1. **Default center-crop breaks tutorials, podcasts, and gameplay**: Tools that default to center crop cut off presentation slides, dual-host podcast frames, and game HUDs. A full-frame **Title Bar** or **Blur Fill** layout preserves 100% of visual context.
2. **One-time packs beat forced subscriptions for occasional clippers**: Most SaaS clippers lock exports behind $15–$29/mo recurring plans. Pay-as-you-go packs (like ClipReap's $4.99 Mini for 60 min / $9.90 Starter for 180 min, never expiring) avoid unused monthly rollover waste.
3. **Workflow-specific landing guides**:
   - [YouTube to Shorts AI](https://freeaiclipper.com/youtube-to-shorts) · [YouTube Clip Maker](https://freeaiclipper.com/youtube-clip-maker) — Turning long YouTube videos into vertical Shorts ([2026 Safe-Zone & Framing Study](https://xxrenzhe.github.io/ai-video-clipper-benchmark/youtube-to-shorts-2026.html))
   - [AI Stream Clipper](https://freeaiclipper.com/stream-clipper) — Clipping Twitch, Kick, and YouTube live streams & VOD replays
   - [Twitch Clip Maker](https://freeaiclipper.com/twitch-clip-maker) — Keeping gameplay + facecam intact from Twitch VODs
   - [Podcast Clip Maker](https://freeaiclipper.com/podcast-clip-maker) — Keeping both hosts in frame
   - [Clipping Campaigns & Rates (2026)](https://freeaiclipper.com/clipping-campaigns) — Content Rewards, Vyro, and Clipping.io rules compared
   - [Sermon Clip Maker](https://freeaiclipper.com/sermon-clip-maker) — Weekly church sermons without cropping scripture slides or paying monthly subscriptions
   - [AI Gaming Clip Maker](https://freeaiclipper.com/ai-gaming-clip-maker) — Facecam split, HUD-safe vertical clips, and loudness-based highlights
   - [YouTube to TikTok Converter](https://freeaiclipper.com/youtube-to-tiktok) · [AI Reel Generator (YouTube to Reels)](https://freeaiclipper.com/youtube-to-reels) — Direct 9:16 exports with safe-zone captions
   - [Webinar & Zoom Recording to Shorts](https://freeaiclipper.com/webinar-to-shorts) · [Sports Highlight Video Maker](https://freeaiclipper.com/sports-highlight-maker)
   - [Kick Clip Maker](https://freeaiclipper.com/kick-clip-maker) · [Pay-As-You-Go AI Video Clipper (No Subscription)](https://freeaiclipper.com/pay-as-you-go-ai-clipper)
   - [CapCut AI Clipper Alternative](https://freeaiclipper.com/capcut-ai-clipper-alternative) · [Whop Clipping Tool](https://freeaiclipper.com/whop-clipping-tool)
   - [Free AI Clipper for Chromebook](https://freeaiclipper.com/ai-clipper-for-chromebook) · [Free Clipping Software](https://freeaiclipper.com/free-clipping-software) (Zero-install browser clipping benchmark: [Chromebook Clipping Guide](https://xxrenzhe.github.io/ai-video-clipper-benchmark/chromebook-clipping-guide.html))


---

## 1b. Commercial Weekly Production & Agency Studio Benchmark (December 2026)

For weekly podcasters, YouTubers, and agencies shipping 20–100+ Shorts/month, one-off auto-clippers often require stacking extra paid tools (Descript for filler cutting, Frame.io for client review, manual Drive uploads). Below is how commercial studio workflows compare:

| Studio / Platform | Entry / Weekly Tier | Cloud & RSS Ingest | Word-Level Filler Cutting + Clean SRT | Dual-Speaker 9:16 Split | White-Label Client Review |
|---|---|---|---|---|---|
| **[ClipReap Studio](https://clipreap.com/)** | **Creator /mo** (300 min) · **Studio /mo** (1,200 min) · **Agency /mo** (4,000 min, 5 seats) | **Drive, Dropbox, Zoom, Riverside, 4 GB upload, YouTube & Podcast RSS 2.0** | **Built-in 3-pane editor + live skip + remapped SRT** | **Native 9:16 Dual-Speaker Split** | **Built-in zero-login portal (Agency)** |
| **Opus Clip** | Starter ~/mo · Pro ~/mo | Link-centric + upload | Caption trim | Auto speaker crop | External (Frame.io) |
| **Vizard.ai** | Creator ~.50/mo+ | Link + upload | Transcript trim | Split layouts | External |
| **Klap** | ~/mo (10 videos) · Pro ~/mo | Link + upload | Caption edit | Auto reframe | External |
| **Descript** | Hobbyist/Creator/Business per-seat | Local/cloud project import | Full multi-track doc editor | Manual scene layout | Branded web share |

Detailed 2026 workflow & pricing comparisons:
- [Opus Clip Alternative (2026 Breakdown)](https://clipreap.com/opus-clip-alternative) · [Vizard AI Alternative](https://clipreap.com/vizard-alternative) · [Klap Alternative](https://clipreap.com/klap-alternative) · [Descript Alternative for Shorts](https://clipreap.com/descript-alternative-for-shorts)
- [Podcast to Shorts (Dual-Speaker Split & Auto-RSS)](https://clipreap.com/podcast-to-shorts) · [3-Pane Transcript Video Editor](https://clipreap.com/transcript-video-editor) · [Agency Video Clipping & White-Label Review](https://clipreap.com/agency-video-clipping)

---

## 2. Local FFmpeg Vertical Clipping Script (`clip_vertical.py`)

If you want to render 16:9 clips into 9:16 vertical MP4s locally with FFmpeg (matching the three layout modes tested above):

```bash
# 1. Title Bar layout (preserves full 16:9 frame on dark background + optional title)
python3 clip_vertical.py input.mp4 output_title.mp4 --start 00:01:12 --duration 42 --layout title

# 2. Blur Fill layout (full 16:9 frame over blurred vertical background)
python3 clip_vertical.py input.mp4 output_blur.mp4 --start 00:01:12 --duration 42 --layout blur

# 3. Center Crop layout (9:16 center punch-in for single talking head)
python3 clip_vertical.py input.mp4 output_crop.mp4 --start 00:01:12 --duration 42 --layout crop

# Optional: burn an .srt subtitle file
python3 clip_vertical.py input.mp4 output_sub.mp4 --start 00:01:12 --duration 42 --layout blur --srt captions.srt
```

### Additional Production Shell Recipes (`scripts/`)
- [`scripts/podcast_dual_host.sh`](scripts/podcast_dual_host.sh) — Two-host podcast 9:16 layouts (`stacked-hosts`, `title-bar`, `blur-fill`) with `-14 LUFS` loudness normalization and optional `--subs captions.srt` safe-zone subtitle burn-in.
- [`scripts/twitch_facecam_split.sh`](scripts/twitch_facecam_split.sh) — Twitch/live-stream HUD-safe 9:16 split layout keeping webcam + full gameplay readable.

### Requirements
- Python 3.9+
- `ffmpeg` installed on PATH (`brew install ffmpeg` / `apt install ffmpeg`)

---

## Contributing Benchmark Updates

Pricing and free limits change often. Pull requests with dated, reproducible test runs (source video URL, clip count, render latency, and free-tier export rules) are welcome!

## License

MIT License — see [LICENSE](LICENSE).
