# ローカル環境でのTFLiteモデル変換ガイド

Google Colabを使用せず、ローカルPC（Windows/Mac/Linux）でTFLiteモデルへの変換を行う手順です。
YOLOv8とOSNetのモデルを変換します。

## 1. 前提条件

- **Python 3.10** (推奨)
- VS Code または ターミナル

## 2. セットアップ手順

プロジェクトの `lib/video_analysis_experiment` ディレクトリで作業を行います。

### 2.1 仮想環境の作成 (推奨)

**Windows (PowerShell):**
```powershell
cd lib/video_analysis_experiment
python -m venv venv
.\venv\Scripts\Activate.ps1
```

### 2.2 ライブラリのインストール

`setup_env.ps1` を使用すると、依存関係の順序を考慮して安全にインストールできます。

```powershell
.\setup_env.ps1
```

## 3. 変換の実行

### 一括変換（YOLOv8 + OSNet）
通常の変換作業はこちらを使用してください。

```bash
python convert_models.py
```

### OSNetのみ再変換
OSNetモデルの変換だけをやり直したい場合は、以下の専用スクリプトが便利です。

```bash
python convert_osnet_only.py
```

## 4. 出力ファイルの確認

処理が完了すると、`output` フォルダに以下のファイルが生成されます。

- `yolov8n_float16.tflite`
- `osnet_x0_25.tflite`

これらのファイルをアプリの `assets/models/` ディレクトリにコピーして使用してください。
