import os
import sys
import shutil
import warnings
import subprocess
import torch


def check_python_version():
    print(f"Current Python Version: {sys.version}")
    print(f"PyTorch Version: {torch.__version__}")



def run_onnx2tf(onnx_path, output_folder):
    """
    Runs onnx2tf via subprocess to convert ONNX to TFLite.
    """
    abs_onnx_path = os.path.abspath(onnx_path)
    abs_output_folder = os.path.abspath(output_folder)

    if not os.path.exists(abs_output_folder):
        os.makedirs(abs_output_folder, exist_ok=True)
        print(f"Created output directory: {abs_output_folder}")

    # onnx2tfコマンドオプション:
    # -i: 入力ONNXファイルパス
    # -o: 出力フォルダパス  
    # -ois: 入力シェイプを明示的に指定 (batch, channels, height, width)
    # -oiqt: INT8量子化モデルも生成 (モバイル向けに推奨)
    cmd = [
        "onnx2tf",
        "-i", abs_onnx_path,
        "-o", abs_output_folder,
        "-ois", "input:1,3,256,128",  # 入力シェイプをNCHW形式で指定
        "-oiqt",  # INT8量子化モデルを生成（モバイル向けに最適）
    ]
    
    print(f"Running onnx2tf command: {' '.join(cmd)}")
    try:
        subprocess.run(cmd, check=True)
        return True
    except subprocess.CalledProcessError as e:
        print(f"Error: onnx2tf command failed with exit code {e.returncode}.")
        return False
    except FileNotFoundError:
        print("Error: onnx2tf command not found. Make sure it is installed in the venv.")
        return False

def convert_osnet_only():
    print("\n[OSNet Conversion Only]")
    print("=" * 30)

    try:
        import torchreid
    except ImportError as e:
        print(f"Error: Missing dependency 'torchreid'. {e}")
        return False

    try:
        print("Step 1: Loading OSNet PyTorch model (osnet_x0_25)...")
        model = torchreid.models.build_model(
            name='osnet_x0_25',
            num_classes=1,
            pretrained=True
        )
        model.eval()

        print("Step 2: Exporting to ONNX...")
        dummy_input = torch.randn(1, 3, 256, 128)
        onnx_path = 'osnet_x0_25.onnx'
        
        # 修正点: 
        # - PyTorch 2.9.x ではデフォルトで新しいDynamoベースのエクスポーターが使われる
        # - dynamo=False を指定してレガシーエクスポーターを使用する（onnx2tfとの互換性のため）
        # - opset_version=11 はonnx2tfで最も安定しているバージョン
        print("Using legacy ONNX exporter with opset_version=11...")
        
        torch.onnx.export(
            model, 
            dummy_input, 
            onnx_path,
            export_params=True,
            opset_version=11,  # opset 11 が onnx2tf との互換性が最も高い
            do_constant_folding=True,  # 定数畳み込みを有効化（onnx2tfに必須）
            input_names=['input'], 
            output_names=['output'],
            dynamo=False  # PyTorch 2.9.x でレガシーエクスポーターを使用するために必須
        )
        print(f"Step 2 Done: Saved to {onnx_path}")


        print("Step 3: Converting ONNX to TFLite using onnx2tf...")
        output_folder = "osnet_only_out"
        
        if run_onnx2tf(onnx_path, output_folder):
             final_file = "osnet_x0_25.tflite"
             
             if os.path.exists(output_folder):
                 files_in_dir = os.listdir(output_folder)
                 # Find the tflite file
                 found_files = [f for f in files_in_dir if f.endswith(".tflite")]
                 if found_files:
                     src = os.path.join(output_folder, found_files[0])
                     shutil.copy(src, final_file)
                     print(f"\nSUCCESS: OSNet conversion successful! Saved to {final_file}")
                     return True
             
             print("Error: TFLite file not found after onnx2tf.")
             return False
        else:
             print("Error: onnx2tf failed.")
             return False
            
    except Exception as e:
        print(f"Error converting OSNet: {e}")
        import traceback
        traceback.print_exc()
        return False

if __name__ == "__main__":
    check_python_version()
    warnings.filterwarnings('ignore')
    os.environ['TF_CPP_MIN_LOG_LEVEL'] = '2'

    convert_osnet_only()
