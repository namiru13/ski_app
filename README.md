# Ski App

スキーチーム向けのモバイルアプリケーション。動画投稿、チャット、AI分析機能を提供します。

## セットアップ手順

### 1. 環境変数の設定

プロジェクトルートに`.env`ファイルを作成し、Supabaseの認証情報を設定してください。

```bash
cp .env.example .env
```

`.env`ファイルを編集し、以下の値を設定：

```
SUPABASE_URL=your_supabase_url_here
SUPABASE_ANON_KEY=your_supabase_anon_key_here
```

### 2. 依存関係のインストール

```bash
flutter pub get
```

### 3. MLモデルのセットアップ

AI分析機能を使用するには、MLモデルをSupabase Storageにアップロードする必要があります。

1. Supabaseダッシュボードで `ml-models` バケットを作成
2. 以下のモデルファイルをアップロード：
   - `yolo.tflite` - 人物検出モデル
   - `osnet.tflite` - 人物再識別モデル

> **注意**: モデルファイルはリポジトリに含まれていません。開発者から別途入手してください。
> ローカル開発時は `local_models/` フォルダにモデルを配置できます。

### 4. アプリの実行

#### 開発時（`.env`ファイルを使用）

```bash
flutter run
```

#### 本番ビルド時（`--dart-define`を使用）

```bash
# Android APKのビルド例
flutter build apk \
  --dart-define=SUPABASE_URL=your_supabase_url \
  --dart-define=SUPABASE_ANON_KEY=your_supabase_anon_key

# iOSのビルド例
flutter build ios \
  --dart-define=SUPABASE_URL=your_supabase_url \
  --dart-define=SUPABASE_ANON_KEY=your_supabase_anon_key
```

## 機能

- **動画投稿**: スキー動画のアップロードと共有
- **チャット**: チームメンバー間のコミュニケーション
- **AI分析**: TFLiteを使用した動画分析（開発中）
- **認証**: Supabase Authによるユーザー認証

## 技術スタック

- **Flutter**: クロスプラットフォームUI開発
- **Riverpod**: 状態管理
- **Supabase**: バックエンド（認証、データベース、ストレージ）
- **TFLite**: オンデバイスAI推論

## セキュリティに関する注意事項

- `.env`ファイルには機密情報が含まれているため、**絶対にGitにコミットしないでください**
- `.gitignore`に`.env`が含まれていることを確認してください
- 本番環境では`--dart-define`を使用して環境変数を注入してください
