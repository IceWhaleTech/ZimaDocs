---
title: ZimaBoard 2でJellyfinのハードウェアトランスコードを有効にするには？
seo_title: "ZimaBoard 2のJellyfinハードウェアトランスコード：Intel Quick Syncの設定"
description: "ZimaOSを搭載したZimaBoard 2で、JellyfinアプリのIntel Quick Syncハードウェアトランスコードを有効にします。Intel N150で動作する設定と、GPUが使われているかの確認方法を説明します。"
type: Docs
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---
## はじめに

Jellyfinは、クライアントが元の形式を再生できない場合や、より低いビットレートが必要な場合に動画を変換（トランスコード）します。CPUでの変換は遅く、4Kではよく失敗します。ZimaBoard 2のIntel N150にはIntel Quick Sync Videoを備えた内蔵GPUがあり、少ない電力でこの処理をハードウェアで行えます。

ZimaOSのApp StoreのJellyfinアプリなら、**コンテナを変更する必要はありません**。コンテナ名は`jellyfin`で、設定は`/DATA/AppData/jellyfin/config`に保存されます。変更が必要なのはJellyfin自体の設定だけです。

このガイドはZimaBoard 2（Intel N150）とZimaOS 1.8.1で検証しました。Jellyfinのインストールについては、[Jellyfin メディアサーバーでどこでも動画を見る方法](./media-server-setup-with-jellyfin)を参照してください。

---
## ZimaOSがすでに用意しているもの

- **GPU。** N150にはIntel UHD Graphics（Alder Lake-N）GPUが内蔵されています。
- **ファームウェア。** カーネルのi915ドライバーが、低消費電力エンコーダーに必要なGuCとHuCのファームウェアを読み込みます。
- **デバイス。** Jellyfinアプリはすでに`/dev/dri`をコンテナに渡しているため、JellyfinからGPUを使えます。
- **ドライバー。** Jellyfin独自のFFmpegビルド（jellyfin-ffmpeg）にIntelのiHD VA-APIドライバーが含まれています。App Storeのイメージ（`linuxserver/jellyfin`）と公式の`jellyfin/jellyfin`イメージの両方に含まれています。

ファームウェアを確認するには、SSHで次を実行します：

```bash
dmesg | grep -E 'GuC|HuC'
# i915 0000:00:02.0: [drm] GT0: GUC: submission enabled
# i915 0000:00:02.0: [drm] GT0: HuC: authenticated for all workloads
```

---
## ステップ1 – Jellyfinでトランスコードを設定する

管理者としてJellyfinを開き、**Dashboard → Playback → Transcoding**（ダッシュボード → 再生 → トランスコード）に移動して、次のように設定します：

| 設定 | 値 | 理由 |
|---|---|---|
| **Hardware acceleration** | Intel QuickSync (QSV) | Intel GPUに最適な方式 |
| **QSV Device** | 空欄のまま | GPUは1つだけ |
| **Enable hardware decoding for** | H264、HEVC、MPEG2、VP9、AV1 | N150はすべてハードウェアでデコード可能 |
| **HEVC 10bit**、**VP9 10bit**、**HEVC RExt** | オン | 10ビットおよびHDRのソース用 |
| **Enable Intel Low-Power H.264 hardware encoder** | オン | N150は低消費電力モードでエンコードします。必要なHuCファームウェアはZimaOSが読み込みます |
| **Enable Intel Low-Power HEVC hardware encoder** | オン | 同上 |
| **Enable hardware encoding** | オン | |
| **Allow encoding in HEVC format** | オン（任意） | HEVCを再生できるクライアント用 |
| **Allow encoding in AV1 format** | **オフ** | N150はAV1をデコードできますが、エンコードはできません |
| **Enable VPP Tone mapping** | オン | GPUでHDRをSDRに変換 |
| **Enable Tone mapping** | オフ | このGPUではVPPトーンマッピングで十分 |
| **Enable throttling** と **Enable segment deletion** | オン | 一時停止中のストリームの処理とディスク使用量を削減 |

ページ下部の**Save**をクリックします。

---
## ステップ2 – GPUが使われているか確認する

1. クライアントで映画を再生し、Jellyfinがトランスコードするように画質を下げます（例：720p、4 Mbps）。
2. **Dashboard**を開きます。アクティブなセッションに**Transcoding**と表示されるはずです。
3. `/DATA/AppData/jellyfin/config/log/`にある最新の`FFmpeg.Transcode-*.log`を開きます。コマンドラインで`h264_qsv`または`hevc_qsv`が使われているはずです。`libx264`や`libx265`が使われている場合、JellyfinはCPUでトランスコードしています。

映画なしでエンコーダーをテストするには、SSHで次を実行します。低消費電力HEVCエンコーダーでテスト映像を5秒間エンコードします：

```bash
docker exec jellyfin /usr/lib/jellyfin-ffmpeg/ffmpeg -hide_banner -v error \
  -init_hw_device vaapi=va:/dev/dri/renderD128 -init_hw_device qsv=qs@va -filter_hw_device qs \
  -f lavfi -i testsrc2=size=1920x1080:rate=30 -t 5 \
  -vf 'format=nv12,hwupload=extra_hw_frames=64' -c:v hevc_qsv -low_power 1 -f null - && echo QSV-OK
```

エラーなしで`QSV-OK`と表示されれば、ハードウェアエンコーダーは動作しています。

---
## トラブルシューティング

| 問題 | 原因と対処 |
|---|---|
| `Failed to initialise VAAPI`または`Device creation failed` | `/dev/dri`がコンテナにありません。アプリの設定で`/dev/dri`をデバイスとして追加し、アプリを再起動してください。 |
| 低消費電力オプションをオンにしたときだけエラーになる | `dmesg`にHuCの行がありません。2つの低消費電力オプションをオフにしてください。エンコードは遅くなりますが動作します。 |
| AV1のエンコードでエラーになる | **Allow encoding in AV1 format**をオフにしてください。N150にはAV1エンコーダーがありません。 |
| まだ再生が途切れる | ステップ2のトランスコードログを確認してください。`libx264`と表示される場合、設定が保存されていません。 |
