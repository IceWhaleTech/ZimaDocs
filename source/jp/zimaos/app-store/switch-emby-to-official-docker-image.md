---
title: ZimaOS で Emby を公式 Docker イメージに切り替える方法
seo_title: "ZimaOS で Emby を公式 Docker イメージに切り替える"
description: "ZimaOS 上の Emby コンテナを /config やメディアフォルダのマッピングを維持したまま、linuxserver/emby から公式 Docker イメージの emby/embyserver に切り替えます。"
type: Docs
author: Vicky
tip: Do not remove this front matter block. The description field is used for the article summary; if left empty, the first paragraph will be used instead.
---

## はじめに

Emby のアプリ設定を編集できること、およびお使いのデバイスから Docker Hub にアクセスできることを確認してください。

現在のイメージ名、タグ、ボリュームマッピング、環境変数、ネットワーク設定を控えておきます。その後、Emby を停止し、`/config` にマッピングされているホスト側フォルダをバックアップしてください。このフォルダには、サーバー設定、ユーザーアカウント、データベース、メタデータが含まれています。

変更の適用中は Emby が一時的に利用できなくなるため、誰もストリーミングしていない時間帯を選んで作業してください。

## 1. Emby のアプリ設定を開く

ZimaOS ダッシュボードで **Emby** のメニューを開き、**Settings** を選択します。メニューの正確な表記は ZimaOS のバージョンによって異なる場合があります。

**Edit Emby** ウィンドウで **Form** タブを選択します。**Service configuration** の下で `emby` サービスを選択し、**Image name** を見つけます。

![ZimaOS の Edit Emby の Form タブで、現在 linuxserver/emby が設定されている Image name フィールドを強調表示した画面](/images/app-store/emby-official-image-current-name.webp)

上のスクリーンショットでは、このフィールドに次のように入力されています。

```text
linuxserver/emby
```

## 2. イメージ名とタグを変更する

**Image name** を次のように変更します。

```text
emby/embyserver
```

**Tag** フィールドも確認します。最新の安定版リリースを使用するには、次のように入力します。

| フィールド | 値 |
| --- | --- |
| Image name | `emby/embyserver` |
| Tag | `latest` |

特定のバージョンを使用したい場合は、[公式イメージリポジトリ](https://hub.docker.com/r/emby/embyserver/tags)から利用可能なタグを選択してください。現在の設定で使用している Emby Server よりも古いバージョンは選択しないでください。

![ZimaOS の Edit Emby の Form タブで、Image name に emby/embyserver、Tag に latest を設定した画面](/images/app-store/emby-official-image-updated-tag.webp)

## 3. コンテナ設定を確認する

保存する前に、次の設定を確認します。

- **設定フォルダ：** `/config` にマッピングするホスト側フォルダを同じまま維持します。
- **メディアフォルダ：** Emby がライブラリを引き続き参照できるよう、ホスト側のパスとコンテナ内のパスの両方を保持します。
- **権限：** 切り替え後に Emby がメタデータ、ポスター、バックアップを保存できない場合は、[ZimaOS で Emby の書き込み権限を修正する](./fix-emby-write-permissions)を参照してフォルダ権限を確認および修正してください。

## 4. 保存して確認する

**Save** をクリックし、ZimaOS がイメージをダウンロードして変更を適用するまで待ちます。

Emby が起動したらダッシュボードから開き、次の点を確認します。

- 既存のアカウントとメディアライブラリにアクセスできること。
- メディアファイルが正常に再生できること。
- 以前使用していた場合、ハードウェアトランスコードが動作すること。

Emby が予期せず初期設定ウィザードを開いた場合は、新しいサーバーを作成する前にいったん中止し、`/config` のマッピングと権限を確認してください。

イメージのダウンロードに失敗する場合は、イメージ名、タグ、Docker Hub への接続を確認してください。Emby が起動してもメディアにアクセスできない場合は、フォルダマッピングと権限設定を見直してください。
