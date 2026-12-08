---
title: Control Hard Drive Cooling Fans (ZimaCube 2 / ZimaCube 2 Pro)
description: "Temporary Device Management Dashboard for ZimaCube 2 and ZimaCube 2 Pro: install it via a one-line command to view and control hard drive cooling fans."
type: Docs
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---

{% note info Applies to %}
ZimaCube 2 and ZimaCube 2 Pro. First-generation ZimaCube models do **not** support hard drive fan management.
{% endnote %}

{% note warn Temporary %}
Hard drive fan control is currently in testing and is provided through a temporary **Device Management Dashboard** in the ZimaOS WebUI. A dedicated app is planned for the final release.
{% endnote %}

## Install the Device Management Dashboard

1. Open the web terminal on your ZimaOS (Settings → General → Developer Mode, turn on the SSH switch and click **Web-based terminal**).

![ZimaOS Settings General tab with the Developer mode View button](/images/zimacube-2-fan-control-dashboard/developer-mode.webp)

![Developer mode page with SSH access turned on and the Web-based terminal arrow highlighted](/images/zimacube-2-fan-control-dashboard/enable-ssh.webp)

2. Log in: enter your ZimaOS account and password (nothing appears on screen while typing the password — this is normal).

![Web-based terminal login prompt showing "Wave login:"](/images/zimacube-2-fan-control-dashboard/terminal-login.webp)

3. Run the script: paste the command below and press Enter:

```bash
curl -fsSL https://tools.zimaos.com/install-zimaos-device-management-dashboard.sh | sudo bash
```

Wait for the installation to complete. Once completed, you will see the new software appear on the dashboard.

## Control the fans

Once the installation is complete, open the **Device Management Dashboard** in the ZimaOS WebUI to view and control the hard drive fans.

![Device Management Dashboard showing drive backplane fan speeds, disk status, and filesystem usage](/images/zimacube-2-fan-control-dashboard/dashboard.webp)

## Need help?

If you run into any issues during installation or use, or if you have any suggestions or feedback, please send them to us. Thank you for your help and support.

👉 [Join the ZimaSpace Discord](https://discord.gg/f9nzbmpMtU)
