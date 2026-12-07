---
title: How to enable Jellyfin hardware transcoding on ZimaBoard 2?
seo_title: "Jellyfin Hardware Transcoding on ZimaBoard 2: Intel Quick Sync Setup"
description: "Turn on Intel Quick Sync hardware transcoding for the Jellyfin app on ZimaBoard 2 with ZimaOS: the settings that work on the Intel N150, and how to check that the GPU is used."
type: Docs
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---
## Introduction

Jellyfin converts a video (transcodes it) when a client cannot play the original format or needs a lower bitrate. On the CPU this is slow and often fails for 4K. The Intel N150 in ZimaBoard 2 has a built-in GPU with Intel Quick Sync Video, which does this work in hardware with little power.

With the Jellyfin app from the ZimaOS App Store, **nothing needs to change in the container**: its container is named `jellyfin` and keeps its settings in `/DATA/AppData/jellyfin/config`. Only Jellyfin's own settings need to change.

This guide was tested on ZimaBoard 2 (Intel N150) with ZimaOS 1.8.1. For installing Jellyfin itself, see [How to Watch Videos Anywhere with Jellyfin Media Server](./media-server-setup-with-jellyfin).

---
## What ZimaOS already provides

- **The GPU.** The N150 has an Intel UHD Graphics (Alder Lake-N) GPU.
- **The firmware.** The kernel's i915 driver loads the GuC and HuC firmware, which the low-power encoder needs.
- **The device.** The Jellyfin app already passes `/dev/dri` into the container, so Jellyfin can reach the GPU.
- **The driver.** Jellyfin's own FFmpeg build (jellyfin-ffmpeg) brings Intel's iHD VA-API driver. Both the App Store image (`linuxserver/jellyfin`) and the official `jellyfin/jellyfin` image include it.

To check the firmware, run this over SSH:

```bash
dmesg | grep -E 'GuC|HuC'
# i915 0000:00:02.0: [drm] GT0: GUC: submission enabled
# i915 0000:00:02.0: [drm] GT0: HuC: authenticated for all workloads
```

---
## Step 1 – Set up transcoding in Jellyfin

Open Jellyfin as an administrator and go to **Dashboard → Playback → Transcoding**. Set:

| Setting | Value | Why |
|---|---|---|
| **Hardware acceleration** | Intel QuickSync (QSV) | The best path for Intel GPUs |
| **QSV Device** | Leave empty | There is only one GPU |
| **Enable hardware decoding for** | H264, HEVC, MPEG2, VP9, AV1 | The N150 decodes all of them in hardware |
| **HEVC 10bit**, **VP9 10bit**, **HEVC RExt** | On | For 10-bit and HDR sources |
| **Enable Intel Low-Power H.264 hardware encoder** | On | The N150 encodes in low-power mode; ZimaOS loads the HuC firmware it needs |
| **Enable Intel Low-Power HEVC hardware encoder** | On | Same as above |
| **Enable hardware encoding** | On | |
| **Allow encoding in HEVC format** | On (optional) | For clients that can play HEVC |
| **Allow encoding in AV1 format** | **Off** | The N150 can decode AV1 but cannot encode it |
| **Enable VPP Tone mapping** | On | Converts HDR to SDR on the GPU |
| **Enable Tone mapping** | Off | VPP tone mapping covers it on this GPU |
| **Enable throttling** and **Enable segment deletion** | On | Less work and less disk space for paused streams |

Click **Save** at the bottom of the page.

---
## Step 2 – Check that the GPU is used

1. Play a film on a client and lower the quality (for example, to 720p at 4 Mbps), so that Jellyfin has to transcode.
2. Open **Dashboard**. The active session should say **Transcoding**.
3. Open the newest `FFmpeg.Transcode-*.log` in `/DATA/AppData/jellyfin/config/log/`. The command line should use `h264_qsv` or `hevc_qsv`. If it uses `libx264` or `libx265`, Jellyfin is transcoding on the CPU.

To test the encoder without a film, run this over SSH. It encodes 5 seconds of a test picture with the low-power HEVC encoder:

```bash
docker exec jellyfin /usr/lib/jellyfin-ffmpeg/ffmpeg -hide_banner -v error \
  -init_hw_device vaapi=va:/dev/dri/renderD128 -init_hw_device qsv=qs@va -filter_hw_device qs \
  -f lavfi -i testsrc2=size=1920x1080:rate=30 -t 5 \
  -vf 'format=nv12,hwupload=extra_hw_frames=64' -c:v hevc_qsv -low_power 1 -f null - && echo QSV-OK
```

`QSV-OK` with no error means the hardware encoder works.

---
## Troubleshooting

| Problem | Cause and fix |
|---|---|
| `Failed to initialise VAAPI` or `Device creation failed` | `/dev/dri` is not in the container. Add `/dev/dri` as a device in the app's settings, then restart the app. |
| Errors only when the low-power options are on | The HuC line is missing from `dmesg`. Turn both low-power options off: encoding gets slower but works. |
| Errors when encoding AV1 | Turn **Allow encoding in AV1 format** off. The N150 has no AV1 encoder. |
| Playback still stutters | Check the transcode log from Step 2. If it shows `libx264`, the settings were not saved. |
