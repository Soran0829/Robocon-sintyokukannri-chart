# Flowbit

Keep Every Project in Orbit.

Flowbitは、ロボコン・研究開発・ハードウェア開発向けの進捗管理アプリです。一般的なToDo管理ではなく、「プロジェクト全体が現在どこで止まっているか」を見るために作っています。

## 技術スタック

- Flutter 3.x
- Dart
- Material 3
- Riverpod
- GoRouter
- Google Fonts
- Feature First Architecture

## フォルダ構成

```text
lib/
  app/                 アプリ全体の入口、テーマ、ルーティング
  core/                将来の共通定数やエラー定義の置き場
  features/            画面や機能ごとの実装
    dashboard/
    dependency/
    settings/
    task/
    team/
  shared/              複数機能で使うModel、Repository、共通Widget
    models/
    services/
    widgets/
```

## なぜFeature Firstか

このアプリはDashboard、Team Detail、Task Detail、Dependency Viewのように、機能単位で画面が増えていきます。初心者が学びながら拡張する場合、Clean Architectureを最初から厳密に分けるよりも、「この画面に関係するWidgetはこのfeatureにある」と分かる方が迷いにくいです。

ただしデータ取得だけはRepositoryへ分けています。これは、今はダミーデータでも、将来Supabaseへ変える可能性が高いからです。

## データの流れ

1. Widgetが `projectProvider` などのProviderを読む
2. Providerが `ProjectRepository` を読む
3. 現在は `DummyProjectRepository` がダミーデータを返す
4. Widgetは返ってきた `Project`、`Team`、`Task` を表示する

## Supabaseへ変更する場所

`lib/shared/services/project_providers.dart` の中で、現在は次のようにしています。

```dart
return DummyProjectRepository();
```

将来は `SupabaseProjectRepository()` を返すように変更し、そのクラス内でSupabaseから取得したデータを `Project`、`Team`、`Task` に変換します。

## 次に追加するとよい機能

- タスク作成・編集フォーム
- 工程ステータス更新
- Supabase Auth
- Supabase Database接続
- Supabase Storageによる工程写真アップロード
- 期限通知
- ブロッカー履歴
- 依存関係の編集UI
