---
title: Jellyfin 升级指南（ZimaOS · NVIDIA GPU）
description: "在 ZimaOS 上把 Jellyfin（NVIDIA GPU 版）从 10.10.6 升级到 12.x 的分步指南：先经过必需的中间版本，避免数据库迁移失败。"
type: Docs
tip: 请勿删除此 front matter 块。description 字段用于文章摘要；若留空，将改用第一段。
---

本指南适用于从 ZimaOS 应用商店安装的 Jellyfin（NVIDIA GPU 版，应用目录 `jellyfin-nvidia`，镜像 `linuxserver/jellyfin`，网页端口 8097）。

## 为什么需要“跳板式”升级

Jellyfin 12.x 首次启动时会执行一次**不可逆的数据库迁移**。如果直接从很老的版本（例如 10.10.6）跳到 12.x，迁移会跨越多个版本的表结构变更，很容易失败，甚至损坏你的媒体库数据库。

因此你必须先升级到中间的“跳板”版本，让数据库逐步完成每个版本的架构变更，最后再进入 12.x。

## 升级路径

| 顺序 | 版本 | 说明 |
|-|-|-|
| 起点 | 10.10.6（或更老） | 当前运行的版本 |
| 跳板 1 | 10.10.7 | 完成 10.10.x 内的迁移 |
| 跳板 2 | 10.11.11 | 完成 10.11.x 的迁移 |
| 最终 | 12.4ubu2604-ls57 | 最终目标版本 |

{% note info 版本从运行中的容器读取 %}
脚本读取的是**容器中当前运行的版本**（而不是 compose 文件里写死的版本），因此即使 compose 里的镜像行已经过时，也不会错误地跳过某个必需的跳板步骤。
{% endnote %}

## 开始之前

1. 保持联网：升级过程需要下载新镜像。
2. 腾出磁盘空间：脚本会打包并备份配置目录（包括数据库）。

## 升级步骤

1. 下载脚本：点击 [jellyfin-upgrade.sh](/docs/downloads/jellyfin-upgrade.sh) 并保存到你的电脑。
2. 上传到 Files：在 ZimaOS 中打开 Files 应用，把下载的 `jellyfin-upgrade.sh` 上传到存储根目录。
3. 打开基于网页的终端：前往 设置 → 通用 → 开发者模式，打开 SSH 开关，点击 **Web-based terminal** 进入网页终端。

![ZimaOS 设置“通用”页，标出开发者模式的 View 按钮](/images/jellyfin-upgrade-guide/developer-mode.webp)

![开发者模式页面，SSH 访问已开启，标出 Web-based terminal 的展开箭头](/images/jellyfin-upgrade-guide/enable-ssh.webp)

4. 登录：使用你的 ZimaOS 账号和密码（输入密码时屏幕上不会显示任何内容——这是正常现象）。

![网页终端登录提示，显示 "Wave login:"](/images/jellyfin-upgrade-guide/terminal-login.webp)

5. 运行脚本：粘贴下面的命令并按回车：

```bash
sudo bash /DATA/jellyfin-upgrade.sh
```

脚本会自动备份配置（包括数据库），然后依次升级 10.10.7 → 10.11.11 → 12.4——无需其他操作。

## 下载脚本

- [jellyfin-upgrade.sh](/docs/downloads/jellyfin-upgrade.sh)

## 重要提示

{% note warn 迁移不可逆 %}
12.x 的数据库迁移是**不可逆**的：请务必让脚本先完成备份再继续，中途不要打断。
{% endnote %}

- **媒体库较大时迁移耗时较长**：如果你的媒体库很大，某个步骤可能需要几分钟才能就绪；脚本每个步骤最多等待 10 分钟。

## 需要帮助？

如果你在 ZimaOS 上升级 Jellyfin 时遇到任何问题，欢迎加入 **ZimaSpace Discord 社区**。我们的团队和社区成员很乐意帮忙。

👉 [加入 ZimaSpace Discord](https://discord.gg/f9nzbmpMtU)
