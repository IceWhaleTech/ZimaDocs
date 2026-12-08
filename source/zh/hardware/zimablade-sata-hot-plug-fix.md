---
title: ZimaBlade SATA 热插拔修复指南
description: "修复运行 ZimaOS 的 ZimaBlade 上 SATA 硬盘检测问题：一键脚本关闭 SATA 链路电源管理，使热插拔的硬盘能被识别。"
type: Docs
tip: 请勿删除此 front matter 块。description 字段用于文章摘要；若留空，将改用第一段。
---

本指南适用于运行 ZimaOS 的 ZimaBlade，表现为插入 SATA 硬盘后系统无法检测到（拔掉硬盘正常，但插上没反应）。

## 为什么会这样

在 ZimaBlade 运行时插入 SATA 硬盘，系统可能检测不到它。这是因为硬盘的省电模式让它的控制器进入“睡眠”，从而错过了新硬盘的插入信号。下面的一键脚本会关闭这个省电模式，重新唤醒检测。

## 开始之前

1. 确保设备已开机，并且你能登录它的网页界面。
2. 准备好你要测试的硬盘。

## 修复步骤

1. 下载脚本：点击 [sata-lpm-fix-install.sh](/docs/downloads/sata-lpm-fix-install.sh) 并保存到你的电脑。
2. 上传到 Files：在 ZimaOS 中打开 Files 应用，把下载的 `sata-lpm-fix-install.sh` 上传到存储根目录（会保存在 `/DATA/` 下）。
3. 打开网页终端：前往 设置 → 通用 → 开发者模式，打开 SSH 开关，点击 **Web-based terminal**。

![ZimaOS 设置“通用”页，标出开发者模式的 View 按钮](/images/zimablade-sata-hot-plug-fix/developer-mode.webp)

![开发者模式页面，SSH 访问已开启，标出 Web-based terminal 的展开箭头](/images/zimablade-sata-hot-plug-fix/enable-ssh.webp)

4. 登录：输入你的 ZimaOS 账号和密码（输入密码时屏幕上不会显示任何内容——这是正常现象）。

![网页终端登录提示，显示 "Wave login:"](/images/zimablade-sata-hot-plug-fix/terminal-login.webp)

5. 运行脚本：粘贴下面的命令并按回车：

```bash
sudo bash /DATA/sata-lpm-fix-install.sh
```

看到 “Installation complete” 时，修复就完成了。

![运行脚本后的终端输出，显示 “Installation complete” 及已启用的服务](/images/zimablade-sata-hot-plug-fix/install-complete.webp)

## 下载脚本

- [sata-lpm-fix-install.sh](/docs/downloads/sata-lpm-fix-install.sh)

## 重要提示

{% note warn 只需运行一次 %}
该修复只需安装一次。上传的脚本文件之后可以删除——不会影响修复效果。
{% endnote %}

- **热插拔需要在首次开机时已连接硬盘**：安装修复后，设备冷启动时 SATA 端口上必须至少连接一块硬盘。只要开机时连接了硬盘，之后的热插拔（拔下再插入硬盘）就能正常工作。如果开机时端口为空，之后再插入的硬盘可能要到下次重启才会被检测到。

## 需要帮助？

如果你遇到任何问题，欢迎加入 **ZimaSpace Discord 社区**。我们的团队和社区成员很乐意帮忙。

👉 [加入 ZimaSpace Discord](https://discord.gg/f9nzbmpMtU)
