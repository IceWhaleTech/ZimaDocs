---
title: ハードドライブ冷却ファンの制御（ZimaCube 2 / ZimaCube 2 Pro）
description: "ZimaCube 2 と ZimaCube 2 Pro 向けの一時的なデバイス管理ダッシュボード：1 行のコマンドでインストールし、ハードドライブ冷却ファンを確認・制御できます。"
type: Docs
tip: このFront Matterブロックは削除しないでください。descriptionフィールドは記事の概要に使用され、空の場合は最初の段落が代わりに使用されます。
---

{% note info 対象 %}
ZimaCube 2 と ZimaCube 2 Pro。第 1 世代の ZimaCube モデルはハードドライブファン管理を**サポートしていません**。
{% endnote %}

{% note warn 一時的な機能 %}
ハードドライブファン制御は現在テスト段階で、ZimaOS WebUI の一時的な**デバイス管理ダッシュボード**を通じて提供されています。正式リリースでは専用アプリが予定されています。
{% endnote %}

## デバイス管理ダッシュボードをインストールする

1. ZimaOS で Web ターミナルを開きます（設定 → 一般 → 開発者モードで、SSH スイッチをオンにして **Web-based terminal** をクリックします）。

![ZimaOS 設定の「一般」タブ、開発者モードの View ボタンを示す](/images/zimacube-2-fan-control-dashboard/developer-mode.webp)

![開発者モードのページ、SSH アクセスがオンになり、Web-based terminal の矢印が強調表示されている](/images/zimacube-2-fan-control-dashboard/enable-ssh.webp)

2. ログイン：ZimaOS のアカウントとパスワードを入力します（パスワード入力中は画面に何も表示されません。これは正常です）。

![「Wave login:」と表示された Web ベースのターミナルのログインプロンプト](/images/zimacube-2-fan-control-dashboard/terminal-login.webp)

3. スクリプトを実行：下のコマンドを貼り付けて Enter を押します。

```bash
curl -fsSL https://tools.zimaos.com/install-zimaos-device-management-dashboard.sh | sudo bash
```

インストールが完了するまで待ちます。完了すると、新しいソフトウェアがダッシュボードに表示されます。

## ファンを制御する

インストールが完了したら、ZimaOS WebUI で**デバイス管理ダッシュボード**を開き、ハードドライブファンを確認・制御します。

![ドライブバックプレーンファンの回転数、ディスク状態、ファイルシステム使用量を表示するデバイス管理ダッシュボード](/images/zimacube-2-fan-control-dashboard/dashboard.webp)

## お困りですか？

インストールや使用中に問題が発生した場合、またはご提案やフィードバックがある場合は、ぜひお送りください。ご協力ありがとうございます。

👉 [ZimaSpace Discord に参加](https://discord.gg/f9nzbmpMtU)
