from ultralytics import YOLO
import cv2
import numpy as np

class PersonDetector:
    def __init__(self, model_path='yolov8n.pt'):
        """
        Initialize YOLO11 person detector
        Args:
            model_path: Path to YOLO model weight
        """
        self.model = YOLO(model_path)
        
    def detect(self, frame):
        """
        Detect persons in a frame
        Args:
            frame: Input image/frame (numpy array)
        Returns:
            list of dict: Detected persons with bbox and confidence
            [
                {'bbox': [x1, y1, x2, y2], 'conf': 0.95, 'class': 0},
                ...
            ]
        """
        # Run inference
        results = self.model(frame, classes=[0], verbose=False) # class 0 is person in COCO
        
        detections = []
        for r in results:
            boxes = r.boxes
            for box in boxes:
                # Get box coordinates in (top, left, bottom, right) format
                b = box.xyxy[0].cpu().numpy() # [x1, y1, x2, y2]
                conf = float(box.conf)
                cls = int(box.cls)
                
                detections.append({
                    'bbox': b.tolist(), # [x1, y1, x2, y2]
                    'conf': conf,
                    'class': cls
                })
                
        return detections

    def draw_detections(self, frame, detections):
        """
        Draw bounding boxes on frame
        """
        frame_copy = frame.copy()
        for det in detections:
            bbox = det['bbox']
            x1, y1, x2, y2 = map(int, bbox)
            cv2.rectangle(frame_copy, (x1, y1), (x2, y2), (0, 255, 0), 2)
            cv2.putText(frame_copy, f"Person: {det['conf']:.2f}", (x1, y1-10),
                       cv2.FONT_HERSHEY_SIMPLEX, 0.5, (0, 255, 0), 2)
        return frame_copy
