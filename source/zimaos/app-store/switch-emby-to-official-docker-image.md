---
title: How to Switch Emby to the Official Docker Image on ZimaOS
seo_title: "Switch Emby to the Official Docker Image on ZimaOS"
description: "Switch your Emby container on ZimaOS from linuxserver/emby to the official emby/embyserver Docker image while keeping your /config and media folder mappings."
type: Docs
author: Vicky
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---

## Before you begin

Make sure you can edit Emby's app settings and your device can access Docker Hub.

Record your current image name, tag, volume mappings, environment variables, and network settings. Then stop Emby and back up the host folder mapped to `/config`. This folder contains your server settings, user accounts, database, and metadata.

Emby will be temporarily unavailable while the change is applied, so choose a time when nobody is streaming.

## 1. Open Emby's app settings

On the ZimaOS dashboard, open the menu for **Emby** and select **Settings**. The exact menu wording may vary by ZimaOS version.

In the **Edit Emby** window, select the **Form** tab. Under **Service configuration**, select the `emby` service and locate **Image name**.

![Edit Emby Form tab in ZimaOS highlighting the Image name field currently set to linuxserver/emby](/images/app-store/emby-official-image-current-name.webp)

In the screenshot above, this field contains:

```text
linuxserver/emby
```

## 2. Change the image name and tag

Change **Image name** to:

```text
emby/embyserver
```

Check the **Tag** field too. To use the latest stable release, enter:

| Field | Value |
| --- | --- |
| Image name | `emby/embyserver` |
| Tag | `latest` |

If you prefer a specific version, choose an available tag from the [official image repository](https://hub.docker.com/r/emby/embyserver/tags). Avoid selecting an older Emby Server version than the one currently using your configuration.

![Edit Emby Form tab in ZimaOS showing Image name set to emby/embyserver and Tag set to latest](/images/app-store/emby-official-image-updated-tag.webp)

## 3. Review the container settings

Before saving, check the following settings:

- **Configuration folder:** Keep the same host folder mapped to `/config`.
- **Media folders:** Preserve both the host paths and the paths inside the container so Emby can still find your libraries.
- **Permissions:** If Emby cannot save metadata, posters, or backups after the switch, follow [Fix Emby Write Permissions on ZimaOS](./fix-emby-write-permissions) to check and fix folder permissions.

## 4. Save and verify

Click **Save** and wait for ZimaOS to download the image and apply the changes.

Once Emby is running, open it from the dashboard and confirm that:

- Your existing account and media libraries are accessible.
- A media file plays successfully.
- Hardware transcoding works, if you previously used it.

If Emby unexpectedly opens the first-time setup wizard, stop and check the `/config` mapping and permissions before creating a new server.

If the image download fails, check the image name, tag, and connection to Docker Hub. If Emby starts but cannot access your media, review the folder mappings and permission settings.
