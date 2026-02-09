import cv2
import argparse
import os
import sys
import numpy as np
from detector import PersonDetector
from reid import PersonReID

def main():
    parser = argparse.ArgumentParser(description='Ski Person Re-ID Experiment')
    parser.add_argument('--reference', type=str, required=True, help='Path to reference image of the target person')
    parser.add_argument('--video', type=str, required=True, help='Path to input video file')
    parser.add_argument('--output', type=str, default='../output/result.mp4', help='Path to output video file')
    parser.add_argument('--threshold', type=float, default=0.6, help='Similarity threshold for Re-ID (0.0-1.0)')
    parser.add_argument('--no-gpu', action='store_true', help='Disable GPU usage')
    
    args = parser.parse_args()
    
    # Paths
    ref_image_path = args.reference
    video_path = args.video
    output_path = args.output
    threshold = args.threshold
    use_gpu = not args.no_gpu
    
    # Check inputs
    if not os.path.exists(ref_image_path):
        print(f"Error: Reference image not found at {ref_image_path}")
        return
    if not os.path.exists(video_path):
        print(f"Error: Video file not found at {video_path}")
        return
        
    # 出力パスを絶対パスに変換（相対パスだとVideoWriterが失敗することがある）
    output_path = os.path.abspath(output_path)
    
    # Ensure output directory exists
    output_dir = os.path.dirname(output_path)
    if output_dir:
        os.makedirs(output_dir, exist_ok=True)
    
    print(f"Output will be saved to: {output_path}")
    print("Initializing models...")
    detector = PersonDetector()
    reid = PersonReID(use_gpu=use_gpu)
    
    # Process reference image
    print(f"Processing reference image: {ref_image_path}")
    ref_img = cv2.imread(ref_image_path)
    if ref_img is None:
        print("Error: Failed to load reference image")
        return
        
    # Ideally, we should detect the person in reference image first to crop
    # For now, we assume the reference image is already cropped or mostly dominated by the person
    ref_detections = detector.detect(ref_img)
    if ref_detections:
        # Pick the largest detection (most confident)
        best_conf = 0
        best_bbox = None
        for det in ref_detections:
            if det['conf'] > best_conf:
                best_conf = det['conf']
                best_bbox = det['bbox']
        
        if best_bbox is not None:
             x1, y1, x2, y2 = map(int, best_bbox)
             # Clamp coordinates
             h, w = ref_img.shape[:2]
             x1, y1 = max(0, x1), max(0, y1)
             x2, y2 = min(w, x2), min(h, y2)
             ref_crop = ref_img[y1:y2, x1:x2]
             print(f"Detected person in reference image with confidence: {best_conf:.2f}")
    else:
        print("Warning: No person detected in reference image. Using full image.")
        ref_crop = ref_img

    if ref_crop.size == 0:
        print("Error: Cropped reference image is empty")
        return

    ref_feature = reid.extract_feature(ref_crop)
    
    # Process video
    cap = cv2.VideoCapture(video_path)
    if not cap.isOpened():
        print("Error: Failed to open video")
        return
        
    width = int(cap.get(cv2.CAP_PROP_FRAME_WIDTH))
    height = int(cap.get(cv2.CAP_PROP_FRAME_HEIGHT))
    fps = cap.get(cv2.CAP_PROP_FPS)
    
    fourcc = cv2.VideoWriter_fourcc(*'mp4v')
    out = cv2.VideoWriter(output_path, fourcc, fps, (width, height))
    
    # VideoWriterが正しく初期化されたか確認
    if not out.isOpened():
        print(f"Error: Failed to create VideoWriter for {output_path}")
        print("Trying alternative codec (XVID with .avi)...")
        # 代替としてXVIDコーデックを使用（Windowsで互換性が高い）
        output_path = output_path.replace('.mp4', '.avi')
        fourcc = cv2.VideoWriter_fourcc(*'XVID')
        out = cv2.VideoWriter(output_path, fourcc, fps, (width, height))
        if not out.isOpened():
            print("Error: Failed to create VideoWriter with alternative codec")
            cap.release()
            return
        print(f"Using alternative output: {output_path}")
    
    print(f"Starting video processing: {video_path}")
    frame_count = 0
    total_frames = int(cap.get(cv2.CAP_PROP_FRAME_COUNT))
    
    while cap.isOpened():
        ret, frame = cap.read()
        if not ret:
            break
            
        frame_count += 1
        if frame_count % 10 == 0:
            print(f"Processing frame {frame_count}/{total_frames}...")
            
        # Detect persons
        detections = detector.detect(frame)
        
        target_detections = []
        
        for det in detections:
            bbox = det['bbox']
            x1, y1, x2, y2 = map(int, bbox)
            
            # Clamp coordinates
            x1, y1 = max(0, x1), max(0, y1)
            x2, y2 = min(width, x2), min(height, y2)
            
            if x2 <= x1 or y2 <= y1:
                continue
                
            person_crop = frame[y1:y2, x1:x2]
            if person_crop.size == 0:
                continue
                
            # Extract features and compare
            feature = reid.extract_feature(person_crop)
            sim = reid.compute_similarity(ref_feature, feature)
            
            # If similarity is high, mark as target
            if sim > threshold:
                det['target'] = True
                det['sim'] = sim
                target_detections.append(det)
            else:
                det['target'] = False
                det['sim'] = sim
        
        # Draw results
        for det in detections:
            bbox = det['bbox']
            x1, y1, x2, y2 = map(int, bbox)
            
            is_target = det.get('target', False)
            sim = det.get('sim', 0.0)
            
            color = (0, 0, 255) # Red for others
            label = f"{sim:.2f}"
            
            if is_target:
                color = (0, 255, 0) # Green for target
                label = f"TARGET {sim:.2f}"
                # Draw thicker box for target
                cv2.rectangle(frame, (x1, y1), (x2, y2), color, 4)
            else:
                # Draw thinner box for others
                cv2.rectangle(frame, (x1, y1), (x2, y2), color, 2)
                
            cv2.putText(frame, label, (x1, y1-10),
                       cv2.FONT_HERSHEY_SIMPLEX, 0.5, color, 2)
                       
        out.write(frame)
        
    cap.release()
    out.release()
    print(f"Processing complete. Output saved to {output_path}")

if __name__ == '__main__':
    main()
