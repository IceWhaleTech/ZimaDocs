---
title: Jellyfin Upgrade Guide (ZimaOS · NVIDIA GPU)
description: "Step-by-step guide to upgrade Jellyfin (NVIDIA GPU version) on ZimaOS from 10.10.6 to 12.x through the required stepping-stone versions, avoiding database migration failures."
type: Docs
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---

This guide applies to Jellyfin installed from the App Store on ZimaOS (NVIDIA GPU version, app directory `jellyfin-nvidia`, image `linuxserver/jellyfin`, web port 8097).

## Why "stepping-stone" upgrades

Jellyfin 12.x performs an **irreversible database migration** on first start. If you jump straight from a very old version (for example 10.10.6) to 12.x, the migration crosses several versions' schema changes, which can easily fail or even corrupt your media library database.

So you must first upgrade to the intermediate "stepping-stone" versions, letting the database complete each version's schema changes step by step, before finally moving to 12.x.

## Upgrade path

| Order | Version | Description |
|-|-|-|
| Starting point | 10.10.6 (or older) | Current running version |
| Stepping stone 1 | 10.10.7 | Completes the migration within 10.10.x |
| Stepping stone 2 | 10.11.11 | Completes the 10.11.x migration |
| Final | 12.4ubu2604-ls57 | Final target version |

{% note info Version is read from the running container %}
The script reads the **version currently running in the container** (not the version hardcoded in the compose file), so even if the image line in compose is stale, it won't incorrectly skip a required stepping-stone step.
{% endnote %}

## Before you begin

1. Stay connected to the internet: the upgrade downloads new images.
2. Free up disk space: the script will pack and back up the config directory (including the database).

## Upgrade steps

1. Download the script: click [jellyfin-upgrade.sh](/docs/downloads/jellyfin-upgrade.sh) and save it to your computer.
2. Upload to Files: open the Files app in ZimaOS and upload the downloaded `jellyfin-upgrade.sh` to the storage root directory.
3. Open the web-based terminal: go to Settings → General → Developer mode, turn on the SSH switch, and click **Web-based terminal** to enter the web-based terminal.

![ZimaOS Settings General tab with the Developer mode View button](/images/jellyfin-upgrade-guide/developer-mode.webp)

![Developer mode page with SSH access turned on and the Web-based terminal arrow highlighted](/images/jellyfin-upgrade-guide/enable-ssh.webp)

4. Log in: use your ZimaOS account and password (nothing will appear on screen while typing the password — this is normal).

![Web-based terminal login prompt showing "Wave login:"](/images/jellyfin-upgrade-guide/terminal-login.webp)

5. Run the script: paste the command below and press Enter:

```bash
sudo bash /DATA/jellyfin-upgrade.sh
```

The script will automatically back up the config (including the database), then upgrade step by step through 10.10.7 → 10.11.11 → 12.4 — no further action needed.

## Download the script

- [jellyfin-upgrade.sh](/docs/downloads/jellyfin-upgrade.sh)

## Important notes

{% note warn Migration is irreversible %}
The 12.x database migration is **irreversible**: be sure to let the script finish its backups before continuing, and don't interrupt it partway.
{% endnote %}

- **Large libraries take a long time to migrate**: if your media library is large, a given step may take several minutes to become ready; the script waits up to 10 minutes per step.

## Need help?

If you run into any issues while upgrading Jellyfin on ZimaOS, feel free to join the **ZimaSpace Discord community**. Our team and community members will be happy to help.

👉 [Join the ZimaSpace Discord](https://discord.gg/f9nzbmpMtU)
