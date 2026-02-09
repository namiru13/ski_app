"""
TFLite Model Export Script Wrapper

このスクリプトは互換性のために残されています。
実際の変換処理は親ディレクトリの `convert_models.py` に移行しました。
これは `onnx-tf` ではなく `onnx2tf` を使用するより堅牢な実装です。
"""

import os
import sys
import subprocess

def main():
    print("=" * 50)
    print("New TFLite Conversion Process")
    print("=" * 50)
    print("移行のお知らせ:")
    print("TFLite変換プロセスは `../convert_models.py` に統合されました。")
    print("このスクリプトは自動的に新しい変換スクリプトを呼び出します。")
    print("-" * 50)

    # 親ディレクトリのパスを取得
    parent_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    script_path = os.path.join(parent_dir, 'convert_models.py')
    
    if not os.path.exists(script_path):
        print(f"Error: {script_path} が見つかりません。")
        return

    # 作業ディレクトリを親ディレクトリに変更して実行
    os.chdir(parent_dir)
    
    try:
        subprocess.run([sys.executable, 'convert_models.py'], check=True)
    except subprocess.CalledProcessError as e:
        print(f"Error: 変換スクリプトの実行に失敗しました。 Exit code: {e.returncode}")
    except Exception as e:
        print(f"Error: 予期せぬエラーが発生しました: {e}")

if __name__ == '__main__':
    main()
