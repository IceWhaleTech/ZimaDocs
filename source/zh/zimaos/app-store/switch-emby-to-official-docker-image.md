---
title: 如何在 ZimaOS 上将 Emby 切换为官方 Docker 镜像
seo_title: "在 ZimaOS 上将 Emby 切换为官方 Docker 镜像"
description: "保留 /config 和媒体文件夹映射，将 ZimaOS 上的 Emby 容器从 linuxserver/emby 切换为官方 Docker 镜像 emby/embyserver。"
type: Docs
author: Vicky
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---

## 开始之前

请确保你可以编辑 Emby 的应用设置，并且你的设备能够访问 Docker Hub。

请先记录当前的镜像名称、标签、存储卷映射、环境变量和网络设置。然后停止 Emby，并备份映射到 `/config` 的宿主机文件夹。该文件夹包含你的服务器设置、用户账号、数据库和元数据。

应用更改期间 Emby 会暂时不可用，请选择无人正在串流播放的时间进行操作。

## 1. 打开 Emby 的应用设置

在 ZimaOS 仪表板上，打开 **Emby** 的菜单并选择 **Settings**。不同版本的 ZimaOS 中，菜单的具体措辞可能略有差异。

在 **Edit Emby** 窗口中，选择 **Form** 标签页。在 **Service configuration** 下，选择 `emby` 服务并找到 **Image name**。

![ZimaOS 中 Edit Emby 的 Form 标签页，高亮显示当前设为 linuxserver/emby 的 Image name 字段](/images/app-store/emby-official-image-current-name.webp)

如上图所示，该字段当前的内容为：

```text
linuxserver/emby
```

## 2. 修改镜像名称和标签

将 **Image name** 修改为：

```text
emby/embyserver
```

同时检查 **Tag** 字段。如需使用最新稳定版，请填写：

| 字段 | 值 |
| --- | --- |
| Image name | `emby/embyserver` |
| Tag | `latest` |

如果你需要使用特定版本，可以从[官方镜像仓库](https://hub.docker.com/r/emby/embyserver/tags)选择一个可用标签。请避免选择低于当前配置所用版本的 Emby Server。

![ZimaOS 中 Edit Emby 的 Form 标签页，显示 Image name 已设为 emby/embyserver 且 Tag 已设为 latest](/images/app-store/emby-official-image-updated-tag.webp)

## 3. 检查容器设置

保存前，请检查以下设置：

- **配置文件夹：** 保持映射到 `/config` 的宿主机文件夹不变。
- **媒体文件夹：** 同时保留宿主机路径和容器内路径，以确保 Emby 仍能找到你的媒体库。
- **权限：** 如果切换后 Emby 无法保存元数据、海报或备份，请按照[修复 ZimaOS 上 Emby 的写入权限](./fix-emby-write-permissions)检查并修复文件夹权限。

## 4. 保存并验证

点击 **Save**，等待 ZimaOS 下载镜像并应用更改。

Emby 运行后，从仪表板将其打开并确认以下各项：

- 现有账号和媒体库均可正常访问。
- 媒体文件能够正常播放。
- 如果你之前启用了硬件转码，确认硬件转码仍然正常工作。

如果 Emby 意外打开了首次设置向导，请先停止操作，并在创建新服务器之前检查 `/config` 的映射和权限。

如果镜像下载失败，请检查镜像名称、标签以及与 Docker Hub 的网络连接。如果 Emby 可以启动但无法访问你的媒体文件，请检查文件夹映射和权限设置。
