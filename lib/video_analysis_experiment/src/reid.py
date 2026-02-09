import torch
import torchreid
import cv2
import numpy as np
from PIL import Image

class PersonReID:
    def __init__(self, model_name='osnet_x0_25', use_gpu=False):
        """
        Initialize OSNet Re-ID model
        Args:
            model_name: Name of the OSNet model (default: osnet_x0_25 for mobile efficiency)
            use_gpu: Whether to use GPU for inference
        """
        self.device = 'cuda' if use_gpu and torch.cuda.is_available() else 'cpu'
        
        # Initialize model
        # using torchreid to load pretrained OSNet
        self.extractor = torchreid.utils.FeatureExtractor(
            model_name=model_name,
            device=self.device
        )
        
    def extract_feature(self, image):
        """
        Extract feature vector from an image
        Args:
            image: numpy array (BGR from OpenCV) or PIL Image
        Returns:
            numpy array: Feature vector normalized
        """
        if isinstance(image, np.ndarray):
            # torchreidのFeatureExtractorはnp.ndarray（RGB形式）または
            # ファイルパス（str）を期待しているため、BGRからRGBに変換するのみ
            # PIL Imageに変換するとTypeErrorが発生する
            image = cv2.cvtColor(image, cv2.COLOR_BGR2RGB)
        else:
            # PIL Imageの場合はnumpy配列に変換
            image = np.array(image)
            
        # Extract features
        # torchreid handles preprocessing (resize, normalize) internally
        features = self.extractor([image])
        return features.cpu().numpy()[0]
        
    def compute_similarity(self, feat1, feat2):
        """
        Compute cosine similarity between two feature vectors
        Args:
            feat1, feat2: Feature vectors
        Returns:
            float: Similarity score (-1.0 to 1.0)
        """
        # Ensure vectors are normalized (FeatureExtractor usually returns normalized checks, but good to be safe for cosine sim)
        norm1 = np.linalg.norm(feat1)
        norm2 = np.linalg.norm(feat2)
        
        if norm1 == 0 or norm2 == 0:
            return 0.0
            
        cos_sim = np.dot(feat1, feat2) / (norm1 * norm2)
        return cos_sim
