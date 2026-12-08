---
title: 控制硬盘散热风扇（ZimaCube 2 / ZimaCube 2 Pro）
description: "面向 ZimaCube 2 与 ZimaCube 2 Pro 的临时设备管理仪表盘：通过一行命令安装，即可查看并控制硬盘散热风扇。"
type: Docs
tip: 请勿删除此 front matter 块。description 字段用于文章摘要；若留空，将改用第一段。
---

{% note info 适用范围 %}
ZimaCube 2 和 ZimaCube 2 Pro。第一代 ZimaCube 机型**不**支持硬盘风扇管理。
{% endnote %}

{% note warn 临时功能 %}
硬盘风扇控制目前处于测试阶段，通过 ZimaOS WebUI 中一个临时的**设备管理仪表盘**提供。正式版本计划推出专门的 App。
{% endnote %}

## 安装设备管理仪表盘

1. 在 ZimaOS 中打开网页终端（设置 → 通用 → 开发者模式，打开 SSH 开关并点击 **Web-based terminal**）。

![ZimaOS 设置“通用”页，标出开发者模式的 View 按钮](/images/zimacube-2-fan-control-dashboard/developer-mode.webp)

![开发者模式页面，SSH 访问已开启，标出 Web-based terminal 的展开箭头](/images/zimacube-2-fan-control-dashboard/enable-ssh.webp)

2. 登录：输入你的 ZimaOS 账号和密码（输入密码时屏幕上不会显示任何内容——这是正常现象）。

![网页终端登录提示，显示 "Wave login:"](/images/zimacube-2-fan-control-dashboard/terminal-login.webp)

3. 运行脚本：粘贴下面的命令并按回车：

```bash
curl -fsSL https://tools.zimaos.com/install-zimaos-device-management-dashboard.sh | sudo bash
```

等待安装完成。完成后，你会在仪表盘上看到这个新软件。

## 控制风扇

安装完成后，在 ZimaOS WebUI 中打开**设备管理仪表盘**，即可查看并控制硬盘风扇。

![设备管理仪表盘，显示硬盘背板风扇转速、硬盘状态与文件系统占用](/images/zimacube-2-fan-control-dashboard/dashboard.webp)

## 需要帮助？

如果你在安装或使用过程中遇到任何问题，或有任何建议和反馈，欢迎发给我们。感谢你的帮助与支持。

👉 [加入 ZimaSpace Discord](https://discord.gg/f9nzbmpMtU)
