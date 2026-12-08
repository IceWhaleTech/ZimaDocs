---
title: ZimaBlade SATA ホットプラグ修正ガイド
description: "ZimaOS を実行する ZimaBlade で SATA ドライブが認識されない問題を修正：SATA のリンク電源管理を無効化し、ホットプラグしたドライブを認識させるワンクリックスクリプト。"
type: Docs
tip: このFront Matterブロックは削除しないでください。descriptionフィールドは記事の概要に使用され、空の場合は最初の段落が代わりに使用されます。
---

このガイドは、ZimaOS を実行する ZimaBlade で、挿入した SATA ドライブが認識されない場合（ドライブの取り外しは機能するが、挿入しても何も起こらない）を対象とします。

## なぜこの現象が起こるのか

ZimaBlade の稼働中に SATA ドライブを挿入すると、システムがそれを検出できないことがあります。これは、ドライブの省電力モードがコントローラを「スリープ」させ、新しいドライブの挿入信号を見逃してしまうためです。下のワンクリックスクリプトは、この省電力モードをオフにして検出を再び有効にします。

## 開始する前に

1. デバイスの電源が入っており、Web インターフェースにログインできることを確認します。
2. テストしたいドライブを用意します。

## 修正手順

1. スクリプトをダウンロード：[sata-lpm-fix-install.sh](/docs/downloads/sata-lpm-fix-install.sh) をクリックしてパソコンに保存します。
2. Files にアップロード：ZimaOS で Files アプリを開き、ダウンロードした `sata-lpm-fix-install.sh` をストレージのルートディレクトリにアップロードします（`/DATA/` 配下に保存されます）。
3. Web ターミナルを開く：設定 → 一般 → 開発者モードに進み、SSH スイッチをオンにして **Web-based terminal** をクリックします。

![ZimaOS 設定の「一般」タブ、開発者モードの View ボタンを示す](/images/zimablade-sata-hot-plug-fix/developer-mode.webp)

![開発者モードのページ、SSH アクセスがオンになり、Web-based terminal の矢印が強調表示されている](/images/zimablade-sata-hot-plug-fix/enable-ssh.webp)

4. ログイン：ZimaOS のアカウントとパスワードを入力します（パスワード入力中は画面に何も表示されません。これは正常です）。

![「Wave login:」と表示された Web ベースのターミナルのログインプロンプト](/images/zimablade-sata-hot-plug-fix/terminal-login.webp)

5. スクリプトを実行：下のコマンドを貼り付けて Enter を押します。

```bash
sudo bash /DATA/sata-lpm-fix-install.sh
```

「Installation complete」と表示されたら修正は完了です。

![スクリプト実行後のターミナル出力。「Installation complete」メッセージと有効化されたサービスが表示されている](/images/zimablade-sata-hot-plug-fix/install-complete.webp)

## スクリプトをダウンロード

- [sata-lpm-fix-install.sh](/docs/downloads/sata-lpm-fix-install.sh)

## 重要な注意事項

{% note warn 実行は一度だけ %}
この修正は一度だけインストールすれば十分です。アップロードしたスクリプトファイルは後で削除しても構いません。修正には影響しません。
{% endnote %}

- **ホットプラグには初回起動時にドライブが接続されている必要がある**：修正をインストールした後は、SATA ポートに少なくとも 1 台のドライブを接続した状態でデバイスをコールドブートする必要があります。ドライブを接続した状態で起動すれば、その後はホットプラグ（ドライブの取り外し・再挿入）が正常に機能します。起動時にポートが空の場合、後から挿入したドライブは次回の再起動まで認識されないことがあります。

## お困りですか？

問題が発生した場合は、**ZimaSpace Discord コミュニティ**にご参加ください。チームとコミュニティメンバーが喜んでお手伝いします。

👉 [ZimaSpace Discord に参加](https://discord.gg/f9nzbmpMtU)
