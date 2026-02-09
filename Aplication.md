# アプリケーション開発方針定義書

## 1. プロジェクト概要
**内容**: スキーの滑走動画から滑走人物を特定するアプリケーション
**目的**: [例: 友人と撮影した動画から、自分が映っているシーンを素早く見つける]

## 2. ターゲットユーザー
- [例: スキー・スノーボードを楽しむグループ]
- [例: スキースクールのコーチと生徒]

## 3. 機能要件 (Requirements)

### 3.1 MVP (Minimum Viable Product) 機能
*リリース初期に必要な最小限の機能*
- [ ] 動画アップロード機能
- [ ] 動画一覧表示
- [ ] 滑走者の自動検知・特定 (AI/ML連携)
    - [ ] 判定対象の滑走者の写真をアップロード
    - [ ] 動画をアップロード
    - [ ] 動画を判定対象の滑走者の写真と比較して、判定対象の滑走者の写真を検知
      - 判定はローカル処理で行う
        - [ ]  Python + OpenCV + PyTorchを使用する、PC上で動画ファイルを読み込んで判定できるか実験する。モデルは YOLO11 + OSNet を使用する。
        - [ ] アプローチ1: Person Re-ID専用モデル (推奨)
            - [ ] 推奨モデル: OSNet (Omni-Scale Network) の軽量版 (osnet_x0_25 など)
                - 理由: Re-IDタスク（服装や持ち物での同定）に特化しており、軽量ながら高い精度が出ます。Torchreid などのライブラリで学習済みモデルが入手可能です。
- [ ] ユーザー認証 (Supabase Auth)

### 3.2 今後追加予定の機能
- [ ] 動画のシェア・ダウンロード
- [ ] コメント機能
- [ ] グループ管理
- [ ] グループチャット機能

## 4. 技術スタック (Tech Stack)

### 4.1 フロントエンド
- **Framework**: Flutter (Dart)
- **Platforms**: Android, iOS, Browser

### 4.2 アーキテクチャ構成案
*※以下の構成を採用予定（必要に応じて変更）*
- **State Management**: flutter_riverpod
- **Routing**: go_router
- **Architecture**: MVVM + Repository Pattern (Riverpod推奨構成)
  - `data`: リポジトリ、データソース
  - `domain`: エンティティ
  - `presentation`: UI、Controller/ViewModel

### 4.3 バックエンド / インフラ
- **BaaS**: Supabase
  - Auth (認証)
  - Database (PostgreSQL)
  - Storage (動画保存)
  - Edge Functions (必要に応じてAI処理のトリガー等)

### 4.4 外部サービス / AI
- [例: Google Cloud Video Intelligence API / Custom ML Model]

## 5. UI/UX デザイン方針
- **テーマカラー**: [色定: 例: 雪をイメージした白と青]

## 6. 開発運用ルール
- **バージョン管理**: Git / GitHub
- **Linter/Formatter**: flutter_lints / pedantic_mono
- **CI/CD**: [GitHub Actions / Codemagic 等]

## 7. マイルストーン
1. **フェーズ1 (プロトタイプ)**: 人物特定機能の開発
2. **フェーズ2 (AI連携)**: ユーザーフレンドリーな動画・画像表示機能
3. **フェーズ3 (リリース)**: ストア公開準備
