---
title: 如何在 ZimaBoard 2 上启用 Jellyfin 硬件转码？
seo_title: "ZimaBoard 2 上的 Jellyfin 硬件转码：设置 Intel Quick Sync"
description: "在运行 ZimaOS 的 ZimaBoard 2 上为 Jellyfin 应用启用 Intel Quick Sync 硬件转码：适用于 Intel N150 的设置，以及如何确认 GPU 正在工作。"
type: Docs
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---
## 介绍

当客户端无法播放原始格式或需要更低的码率时，Jellyfin 会转换视频（转码）。用 CPU 转码速度慢，处理 4K 时经常失败。ZimaBoard 2 的 Intel N150 内置带有 Intel Quick Sync Video 的 GPU，可以用很低的功耗以硬件方式完成转码。

使用 ZimaOS 应用商店中的 Jellyfin 应用时，**无需修改容器**：容器名为 `jellyfin`，设置保存在 `/DATA/AppData/jellyfin/config`。只需要修改 Jellyfin 自身的设置。

本指南已在 ZimaBoard 2（Intel N150）和 ZimaOS 1.8.1 上测试。如需安装 Jellyfin，请参阅[如何通过 Jellyfin 媒体服务器在任何地方观看视频](./media-server-setup-with-jellyfin)。

---
## ZimaOS 已经提供的内容

- **GPU。** N150 内置 Intel UHD Graphics（Alder Lake-N）GPU。
- **固件。** 内核的 i915 驱动会加载低功耗编码器所需的 GuC 和 HuC 固件。
- **设备。** Jellyfin 应用已将 `/dev/dri` 传入容器，因此 Jellyfin 可以访问 GPU。
- **驱动。** Jellyfin 自带的 FFmpeg 版本（jellyfin-ffmpeg）包含 Intel 的 iHD VA-API 驱动。应用商店的镜像（`linuxserver/jellyfin`）和官方的 `jellyfin/jellyfin` 镜像都包含它。

要检查固件，请通过 SSH 运行：

```bash
dmesg | grep -E 'GuC|HuC'
# i915 0000:00:02.0: [drm] GT0: GUC: submission enabled
# i915 0000:00:02.0: [drm] GT0: HuC: authenticated for all workloads
```

---
## 第 1 步 – 在 Jellyfin 中设置转码

以管理员身份打开 Jellyfin，进入 **Dashboard → Playback → Transcoding**（控制台 → 播放 → 转码），按如下设置：

| 设置 | 值 | 原因 |
|---|---|---|
| **Hardware acceleration** | Intel QuickSync (QSV) | Intel GPU 的最佳方式 |
| **QSV Device** | 留空 | 只有一个 GPU |
| **Enable hardware decoding for** | H264、HEVC、MPEG2、VP9、AV1 | N150 可以硬件解码以上全部格式 |
| **HEVC 10bit**、**VP9 10bit**、**HEVC RExt** | 开启 | 用于 10 位和 HDR 片源 |
| **Enable Intel Low-Power H.264 hardware encoder** | 开启 | N150 以低功耗模式编码；所需的 HuC 固件由 ZimaOS 加载 |
| **Enable Intel Low-Power HEVC hardware encoder** | 开启 | 同上 |
| **Enable hardware encoding** | 开启 | |
| **Allow encoding in HEVC format** | 开启（可选） | 用于能播放 HEVC 的客户端 |
| **Allow encoding in AV1 format** | **关闭** | N150 可以解码 AV1，但无法编码 |
| **Enable VPP Tone mapping** | 开启 | 在 GPU 上将 HDR 转换为 SDR |
| **Enable Tone mapping** | 关闭 | 在此 GPU 上 VPP 色调映射已足够 |
| **Enable throttling** 和 **Enable segment deletion** | 开启 | 减少暂停中的串流的处理量和磁盘占用 |

点击页面底部的 **Save**。

---
## 第 2 步 – 确认正在使用 GPU

1. 在客户端播放一部电影并降低画质（例如 720p、4 Mbps），让 Jellyfin 必须转码。
2. 打开 **Dashboard**。活动会话应显示 **Transcoding**。
3. 打开 `/DATA/AppData/jellyfin/config/log/` 中最新的 `FFmpeg.Transcode-*.log`。命令行中应使用 `h264_qsv` 或 `hevc_qsv`。如果使用的是 `libx264` 或 `libx265`，说明 Jellyfin 正在用 CPU 转码。

如需在没有电影的情况下测试编码器，请通过 SSH 运行以下命令。它会用低功耗 HEVC 编码器编码 5 秒的测试画面：

```bash
docker exec jellyfin /usr/lib/jellyfin-ffmpeg/ffmpeg -hide_banner -v error \
  -init_hw_device vaapi=va:/dev/dri/renderD128 -init_hw_device qsv=qs@va -filter_hw_device qs \
  -f lavfi -i testsrc2=size=1920x1080:rate=30 -t 5 \
  -vf 'format=nv12,hwupload=extra_hw_frames=64' -c:v hevc_qsv -low_power 1 -f null - && echo QSV-OK
```

输出 `QSV-OK` 且没有错误，表示硬件编码器工作正常。

---
## 故障排除

| 问题 | 原因与解决方法 |
|---|---|
| `Failed to initialise VAAPI` 或 `Device creation failed` | 容器中没有 `/dev/dri`。在应用设置中将 `/dev/dri` 添加为设备，然后重启应用。 |
| 只有开启低功耗选项时才出错 | `dmesg` 中缺少 HuC 那一行。关闭两个低功耗选项：编码会变慢，但可以正常工作。 |
| 编码 AV1 时出错 | 关闭 **Allow encoding in AV1 format**。N150 没有 AV1 编码器。 |
| 播放仍然卡顿 | 查看第 2 步中的转码日志。如果显示 `libx264`，说明设置没有保存。 |
