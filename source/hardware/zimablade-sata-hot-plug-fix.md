---
title: ZimaBlade SATA Hot-Plug Fix Guide
description: "Fix SATA drive detection on ZimaBlade running ZimaOS: a one-click script that disables SATA link power management so hot-plugged drives are detected."
type: Docs
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---

This guide applies to a ZimaBlade running ZimaOS where an inserted SATA drive is not detected (removing the drive works, but inserting it does nothing).

## Why this happens

When you insert a SATA drive into a ZimaBlade while it is running, the system may fail to detect it. This is because the drive's power-saving mode puts its controller to "sleep", so it misses the new drive's insertion signal. The one-click script below turns off this power-saving mode and wakes the detection back up.

## Before you begin

1. Make sure the device is powered on and you can log into its web interface.
2. Have the drive you want to test ready.

## Fix steps

1. Download the script: click [sata-lpm-fix-install.sh](/docs/downloads/sata-lpm-fix-install.sh) and save it to your computer.
2. Upload to Files: open the Files app in ZimaOS and upload the downloaded `sata-lpm-fix-install.sh` to the storage root directory (it will be saved under `/DATA/`).
3. Open the web terminal: go to Settings → General → Developer Mode, turn on the SSH switch, and click **Web-based terminal**.

![ZimaOS Settings General tab with the Developer mode View button](/images/zimablade-sata-hot-plug-fix/developer-mode.webp)

![Developer mode page with SSH access turned on and the Web-based terminal arrow highlighted](/images/zimablade-sata-hot-plug-fix/enable-ssh.webp)

4. Log in: enter your ZimaOS account and password (nothing appears on screen while typing the password — this is normal).

![Web-based terminal login prompt showing "Wave login:"](/images/zimablade-sata-hot-plug-fix/terminal-login.webp)

5. Run the script: paste the command below and press Enter:

```bash
sudo bash /DATA/sata-lpm-fix-install.sh
```

When you see "Installation complete", the fix is done.

![Terminal output after running the script, showing the "Installation complete" message and enabled service](/images/zimablade-sata-hot-plug-fix/install-complete.webp)

## Download the script

- [sata-lpm-fix-install.sh](/docs/downloads/sata-lpm-fix-install.sh)

## Important notes

{% note warn Run once only %}
The fix only needs to be installed once. The script file you uploaded can be deleted afterwards — it does not affect the fix.
{% endnote %}

- **Hot-plug requires a drive connected at first boot**: after installing the fix, the device must cold-boot with at least one drive already connected to the SATA port. Once it has booted with a drive connected, hot-plug (removing and re-inserting drives) works normally. If the port is empty at boot, a drive inserted later may not be detected until the next reboot.

## Need help?

If you run into any issues, feel free to join the **ZimaSpace Discord community**. Our team and community members will be happy to help.

👉 [Join the ZimaSpace Discord](https://discord.gg/f9nzbmpMtU)
