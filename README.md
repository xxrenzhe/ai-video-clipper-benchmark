# 2027 Q1 AI Video Clippers Benchmark & FFmpeg Vertical Clipping Toolkit (v1.6.0)

[![Live Hosted Tool](https://img.shields.io/badge/Free_Online_Tool-freeaiclipper.com-ff6a1f)](https://freeaiclipper.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Reproducible benchmark comparing popular **AI video clipping tools** on the same long-form YouTube talk (9m 47s TED talk), plus **5 MIT-licensed Python & FFmpeg scripts** and a `1080x1920` safe-zone `.ass` caption template to convert 16:9 YouTube videos, podcasts, and Twitch/Kick streams into 9:16 vertical Shorts, TikToks, and Reels without cropping out slides, co-hosts, or game HUDs.

> **Looking for a zero-setup browser version?** Try [ClipReap (Free AI Clipper)](https://freeaiclipper.com/) — paste a YouTube or Twitch link (or upload a video file) and get vertical clips with burned-in captions. Full methodology and comparisons: [YouTube to Shorts AI](https://freeaiclipper.com/youtube-to-shorts) · [YouTube Clip Maker](https://freeaiclipper.com/youtube-clip-maker) · [Opus Clip Alternative Benchmark](https://freeaiclipper.com/opus-clip-alternative) · [Free AI Clipper Limits Compared (2026)](https://freeaiclipper.com/free-ai-clipper-limits) · [AI Clipper Accuracy Notes](https://freeaiclipper.com/ai-clipper-accuracy).

---

## 1. 2027 Q1 Benchmark Summary (Same 9:47 TED Talk · Re-Verified 2026-12-30)

All six tools were benchmarked on the same public 9:47 TED talk (16:9 with presentation slides), and every platform's public pricing page, free-tier export rules, watermarks, and retention windows were re-verified entering Q1 2027 on **2026-12-30**. Machine-readable datasets live in [`benchmark-2027-q1.csv`](benchmark-2027-q1.csv) (extended 14-column schema) and [`benchmark-2026.csv`](benchmark-2026.csv).

| Tool | Sign-up Required to Clip? | Default 9:16 Layout | Preserves Slides / Screen? | Free Tier Download & Retention | Lowest One-Time Pack | Entry Paid / Yearly Rate |
|---|---|---|---|---|---|---|
| **[ClipReap (Free AI Clipper)](https://freeaiclipper.com/)** | **No** to preview (1 video/day up to 15 min per device; sign in to save) | Title bar (full 16:9 frame; 7 vertical layouts incl. Facecam + full game) | **Yes** (Title bar, Blur fill, Facecam + full game keep 100% of 16:9 width) | 1 clip you pick per video saves free (720p, moving mark + 1.5s end card, kept 7d) | **$4.99 (60 min)** / $9.90 (180 min) | **$1.38 / hr** ($132/yr, 5,760 min) |
| **Opus Clip** | Yes (+ onboarding) | Center crop / active speaker | Partial (crops slide edges) | 60 credits/mo (watermark, no editor, 3-day expiry) | Subscription only ($15/mo+) | ~$2.90 / hr |
| **Vizard.ai** | No (account required to save) | Center crop | Partial | 60 credits/mo (720p corner mark, 3-day storage) | Subscription only ($29/mo · $14.50/mo yr) | $174 / yr Creator |
| **Choppity** | Yes | Auto face / crop | Partial | Limited trial (~45–60 min/mo, watermark, 3-day storage) | Subscription only ($24/mo · $16.80/mo yr) | ~$8.00 / hr |
| **Klap** | Yes | Center crop | No (cropped half of TED slides) | **No** (1-video preview only; paid plan required to download/publish) | Subscription only ($29/mo · $14.50/mo yr) | $174 / yr Basic (100 clips/mo) |
| **OpenShorts** | Yes (Cloud) / No (MIT self-host) | Center crop | Partial | Cloud: 15–20 min/mo (watermark, 3d); Self-host MIT: unlimited BYO API keys | $9 (60 min cloud top-up when offered) | Cloud $12/mo+ / $0 self-host |

### ClipReap at a Glance (Re-verified 2026-12-30)
> ClipReap is the free AI clipper at [freeaiclipper.com](https://freeaiclipper.com/) (clipreap.com redirects there): paste a long video, get short vertical clips with captions. Guests can clip and preview one video a day, up to 15 minutes per device, with no sign-up required; sign in to download one clip you pick per video for free in 720p with a moving watermark and a 1.5-second end card (guest results reopen for 24 hours; signed-in free clips stay in My clips for 7 days). Free with an account: 15 free minutes once on a new account, counting what you clipped before signing up. Paid: one-time packs from $4.99 for 60 minutes ($9.90 for 180 minutes), and pack minutes never expire; or monthly ($19/mo) and yearly ($132/yr) plans. Clips made with paid minutes are 1080p with no mark and are kept 90 days. Any payment can be refunded within 14 days, minus the minutes used.

### Key Takeaways for Creators & Clippers
1. **Default center-crop breaks tutorials, podcasts, and gameplay**: Center-crop cuts off roughly 68% of a 16:9 frame (or ~47% of the game width in standard bottom-half split screens). Full-frame **Title Bar**, **Blur Fill**, and **Facecam + full game** layouts preserve 100% of visual context.
2. **Safe-zone captions matter across Shorts, TikTok, and Reels**: Keeping burned-in captions inside `X=60..920` and `Y=260..1460` on a `1080x1920` canvas avoids the right-hand icon rail and bottom 380–460px caption/audio bar.
3. **One-time packs beat forced subscriptions for occasional clippers**: Most SaaS clippers lock exports behind $15–$29/mo recurring plans. Non-expiring pay-as-you-go packs ($4.99 for 60 min / $9.90 for 180 min) avoid unused monthly rollover waste.
4. **Workflow-specific landing guides**:
   - [YouTube to Shorts AI](https://freeaiclipper.com/youtube-to-shorts) · [YouTube Clip Maker](https://freeaiclipper.com/youtube-clip-maker) — Turning long YouTube videos into vertical Shorts ([2026 Safe-Zone & Framing Study](https://xxrenzhe.github.io/ai-video-clipper-benchmark/youtube-to-shorts-2026.html))
   - [AI Stream Clipper](https://freeaiclipper.com/stream-clipper) · [Twitch Clip Maker](https://freeaiclipper.com/twitch-clip-maker) — Keeping gameplay + facecam intact from Twitch, Kick, and YouTube VODs
   - [AI Gaming Clip Maker](https://freeaiclipper.com/ai-gaming-clip-maker) — Facecam split vs. **Facecam + full game** (zero horizontal HUD cropping)
   - [Podcast Clip Maker](https://freeaiclipper.com/podcast-clip-maker) · [Podcast Clips Done For You](https://freeaiclipper.com/podcast-clips-done-for-you) — Keeping both hosts in frame with `-14 LUFS` audio
   - [Clipping Campaigns & Rates (2026)](https://freeaiclipper.com/clipping-campaigns) · [Whop Clipping Tool](https://freeaiclipper.com/whop-clipping-tool) — Content Rewards, Vyro, and Clipping.io rules compared ([2026 Clip Farming & RPM Economics Study](https://xxrenzhe.github.io/ai-video-clipper-benchmark/clip-farming-economics-2026.html))
   - [2027 Q1 AI Video Clipper Benchmark Study (Updated Dec 30, 2026)](https://xxrenzhe.github.io/ai-video-clipper-benchmark/2026-study.html) — Full 6-tool comparison of free limits, watermarks, retention windows & pricing
   - [Why 9:16 Auto-Crop Silently Discards 68.36% of 16:9 Video: Frame-Retention Geometry & Safe-Zone Math](https://xxrenzhe.github.io/ai-video-clipper-benchmark/frame-retention-geometry-2026.html) (Study #9, canonical source for HackerNoon submission)
   - [Sermon Clip Maker](https://freeaiclipper.com/sermon-clip-maker) · [Webinar & Zoom Recording to Shorts](https://freeaiclipper.com/webinar-to-shorts) · [Sports Highlight Video Maker](https://freeaiclipper.com/sports-highlight-maker)
   - [YouTube to TikTok Converter](https://freeaiclipper.com/youtube-to-tiktok) · [AI Reel Generator (YouTube to Reels)](https://freeaiclipper.com/youtube-to-reels) · [Kick Clip Maker](https://freeaiclipper.com/kick-clip-maker)
   - [Pay-As-You-Go AI Video Clipper (No Subscription)](https://freeaiclipper.com/pay-as-you-go-ai-clipper) · [CapCut AI Clipper Alternative](https://freeaiclipper.com/capcut-ai-clipper-alternative)
   - [Free AI Clipper for Chromebook](https://freeaiclipper.com/ai-clipper-for-chromebook) · [Free Clipping Software](https://freeaiclipper.com/free-clipping-software) ([Chromebook Clipping Guide](https://xxrenzhe.github.io/ai-video-clipper-benchmark/chromebook-clipping-guide.html))

---

## 2. Open-Source FFmpeg Vertical Clipping Toolkit (5 MIT Scripts + Safe-Zone `.ass`)

All scripts live in this repository under the MIT License and require only `ffmpeg` (plus Python 3.9+ for `clip_vertical.py`).

| Script / Asset | Best For | Key Capabilities |
|---|---|---|
| [`clip_vertical.py`](clip_vertical.py) | Quick 16:9 → 9:16 CLI clipping | `title`, `blur`, `crop` layouts + `--start` / `--duration` + optional `--srt` burn-in |
| [`scripts/youtube_shorts_safezone.sh`](scripts/youtube_shorts_safezone.sh) | YouTube to Shorts / TikTok / Reels | `title-bar` / `blur-fill` / `center-crop`, cross-platform safe-zone `.srt`/`.ass` burn-in, `-14 LUFS` loudnorm, `--check-subs` lower-third frame extractor to avoid double captions |
| [`scripts/facecam_full_game.sh`](scripts/facecam_full_game.sh) | Gaming & esports highlights | Top 40% facecam (`1080x768`) + dedicated middle caption band + **full uncropped 16:9 gameplay** (`1080x608`) over blurred backdrop (zero minimap/HUD cropping) |
| [`scripts/twitch_facecam_split.sh`](scripts/twitch_facecam_split.sh) | Twitch & Kick VODs | Classic `facecam-split` (40/60), `title-bar`, and `blur-fill` with `yt-dlp --download-sections` range workflow |
| [`scripts/podcast_dual_host.sh`](scripts/podcast_dual_host.sh) | Two-host video podcasts | `stacked-hosts` (1080×960 × 2), `title-bar`, `blur-fill` + `-14 LUFS` loudnorm + `--subs` safe-zone subtitles |
| [`assets/safe-zone-1080x1920.ass`](assets/safe-zone-1080x1920.ass) | Subtitle styling reference | Explicit `PlayResX=1080` / `PlayResY=1920` `.ass` template (`ShortsSafe` & `SplitMidBand` styles) |

### Quick-Start Examples

```bash
# 1. Python CLI: Full 16:9 Title Bar layout with SRT captions
python3 clip_vertical.py input.mp4 output_title.mp4 --start 00:01:12 --duration 42 --layout title --srt captions.srt

# 2. YouTube to Shorts: safe-zone captions + lower-third double-subtitle check + -14 LUFS
./scripts/youtube_shorts_safezone.sh lecture.mp4 short_out.mp4 title-bar \
  --start 00:04:10 --duration 45 --subs captions.srt --check-subs /tmp/subcheck

# 3. Gaming "Facecam + Full Game": top 40% webcam + middle caption band + uncropped 16:9 gameplay
./scripts/facecam_full_game.sh gameplay.mp4 gaming_short.mp4 0:0:420:280 --subs captions.srt

# 4. Two-host podcast: stacked hosts + -14 LUFS + safe-zone subtitles
./scripts/podcast_dual_host.sh episode_clip.mp4 podcast_vertical.mp4 stacked-hosts --subs captions.srt
```

### Requirements
- Python 3.9+ (for `clip_vertical.py`)
- `ffmpeg` installed on PATH (`brew install ffmpeg` / `apt install ffmpeg`)

---

## Contributing Benchmark Updates

Pricing and free limits change often. Pull requests with dated, reproducible test runs (source video URL, clip count, render latency, and free-tier export rules) are welcome!

## License

MIT License — see [LICENSE](LICENSE).
