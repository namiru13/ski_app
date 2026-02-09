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
    # パスを絶対パスに変換（パスエラー回避のため）
    abs_onnx_path = os.path.abspath(onnx_path)
    abs_output_folder = os.path.abspath(output_folder)

    if not os.path.exists(abs_output_folder):
        os.makedirs(abs_output_folder, exist_ok=True)
        print(f"Created output directory: {abs_output_folder}")

    # -nos: skip onnx-simplifier
    # -v: verbose (詳細ログを表示してエラー原因を探る)
    cmd = [
        "onnx2tf",
        "-i", abs_onnx_path,
        "-o", abs_output_folder,
        "-nos",
        "-v", "info"
    ]
    
    print(f"Running onnx2tf command: {' '.join(cmd)}")
    try:
        # check=Trueでエラー時に例外を発生させる
        subprocess.run(cmd, check=True)
        return True
    except subprocess.CalledProcessError as e:
        print(f"Error: onnx2tf command failed with exit code {e.returncode}.")
        return False
    except FileNotFoundError:
        print("Error: onnx2tf command not found. Make sure it is installed in the venv.")
        return False

def convert_yolo():
    print("\n[1/3] Starting YOLOv8 Conversation...")
    try:
        from ultralytics import YOLO
    except ImportError:
        print("Error: ultralytics not found.")
        return False

    try:
        model = YOLO('yolov8n.pt')
        
        print("Step 1: Exporting YOLOv8 to ONNX...")
        # YOLOはデフォルト設定に任せるのが一番安全
        model.export(format='onnx', imgsz=640) 
        
        onnx_file = 'yolov8n.onnx'
        if not os.path.exists(onnx_file):
            print("Error: YOLOv8 ONNX export failed.")
            return False

        print("Step 2: Converting YOLOv8 ONNX to TFLite via onnx2tf...")
        output_folder = "yolo_tflite_out"
        
        if run_onnx2tf(onnx_file, output_folder):
            final_file = "yolov8n_float16.tflite"
            
            # フォルダの中身を確認（デバッグ用）
            files_in_dir = os.listdir(output_folder)
            print(f"Files in output folder: {files_in_dir}")

            found_files = [f for f in files_in_dir if f.endswith(".tflite")]
            
            if found_files:
                src = os.path.join(output_folder, found_files[0])
                shutil.copy(src, final_file)
                print(f"YOLOv8 conversion successful! Saved to {final_file}")
                return True
            else:
                 print("Error: TFLite file not found in output folder even though onnx2tf finished.")
                 return False
        else:
             print("Error: onnx2tf failed for YOLOv8.")
             return False

    except Exception as e:
        print(f"Error converting YOLOv8: {e}")
        import traceback
        traceback.print_exc()
        return False

def convert_osnet():
    print("\n[2/3] Starting OSNet Conversion...")
    try:
        import torchreid
    except ImportError as e:
        print(f"Error: Missing dependency. {e}")
        return False

    try:
        print("Step 1: Loading OSNet PyTorch model...")
        model = torchreid.models.build_model(
            name='osnet_x0_25',
            num_classes=1,
            pretrained=True
        )
        model.eval()

        print("Step 2: Exporting to ONNX...")
        dummy_input = torch.randn(1, 3, 256, 128)
        onnx_path = 'osnet_x0_25.onnx'
        
        # ★重要修正: opset_version を 18 に設定
        # PyTorchのバージョンが新しいため、下位互換変換(downgrade)でクラッシュするのを防ぐ
        print("Using opset_version=18 to match PyTorch default...")
        
        torch.onnx.export(
            model, 
            dummy_input, 
            onnx_path,
            export_params=True,
            opset_version=18,     # 17で失敗したので18にする
            do_constant_folding=True, 
            input_names=['input'], 
            output_names=['output']
        )
        print("Step 2 Done: ONNX exported successfully.")

        print("Step 3: Converting ONNX to TFLite using onnx2tf...")
        output_folder = "osnet_tflite_out"
        
        if run_onnx2tf(onnx_path, output_folder):
             final_file = "osnet_x0_25.tflite"
             
             # フォルダの中身を確認
             if os.path.exists(output_folder):
                 files_in_dir = os.listdir(output_folder)
                 print(f"Files in output folder: {files_in_dir}")
                 
                 found_files = [f for f in files_in_dir if f.endswith(".tflite")]
                 if found_files:
                     src = os.path.join(output_folder, found_files[0])
                     shutil.copy(src, final_file)
                     print(f"OSNet conversion successful! Saved to {final_file}")
                     return True
             
             print("Error: TFLite file not found after onnx2tf.")
             return False
        else:
             print("Error: onnx2tf failed for OSNet.")
             return False
            
    except Exception as e:
        print(f"Error converting OSNet: {e}")
        import traceback
        traceback.print_exc()
        return False

def organize_files():
    print("\n[3/3] Organizing files...")
    output_dir = 'output'
    os.makedirs(output_dir, exist_ok=True)

    # Move YOLO
    src_yolo = "yolov8n_float16.tflite"
    if os.path.exists(src_yolo):
        dst = os.path.join(output_dir, src_yolo)
        shutil.copy(src_yolo, dst)
        print(f"Copied: {src_yolo} -> {dst}")
    else:
        print("Warning: YOLO TFLite output not found.")

    # Move OSNet
    src_osnet = 'osnet_x0_25.tflite'
    if os.path.exists(src_osnet):
        dst = os.path.join(output_dir, src_osnet)
        shutil.copy(src_osnet, dst)
        print(f"Copied: {src_osnet} -> {dst}")
    else:
        print(f"Warning: {src_osnet} not found.")
    
    print(f"\nSaved models to: {os.path.abspath(output_dir)}")

if __name__ == "__main__":
    check_python_version()
    warnings.filterwarnings('ignore')
    os.environ['TF_CPP_MIN_LOG_LEVEL'] = '2'

    convert_yolo()
    convert_osnet()
    organize_files()
