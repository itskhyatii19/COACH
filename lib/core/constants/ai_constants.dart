// Copyright 2024 PosePilot AI. All rights reserved.
// Use of this source code is governed by a BSD-style license.

/// Constants used by the on-device AI pipeline.
///
/// These values define thresholds, model parameters, and scoring
/// configuration for the real-time pose coaching system. All values
/// are tuned for optimal balance between accuracy and performance.
///
/// Categories:
/// - **Model Input Sizes**: Expected tensor dimensions per model.
/// - **Keypoint Counts**: Number of landmarks per detector.
/// - **Confidence Thresholds**: Minimum scores for valid detections.
/// - **Scoring**: Pose score ranges and auto-capture gates.
/// - **Stability**: Parameters for steady-pose detection.
/// - **Temporal Smoothing**: Filters for jitter reduction.
/// - **Frame Processing**: Target FPS and budget constraints.
/// - **Model Paths**: Asset paths for TFLite models.
/// - **Coaching**: Instruction timing and limits.
abstract final class AIConstants {
  // ────────────────────────────────────────────
  // Model Input Sizes
  // ────────────────────────────────────────────

  /// MoveNet Lightning input tensor size (192×192).
  static const int moveNetLightningSize = 192;

  /// MoveNet Thunder input tensor size (256×256).
  static const int moveNetThunderSize = 256;

  /// MediaPipe Pose input tensor size (256×256).
  static const int mediaPipePoseSize = 256;

  /// MediaPipe Face Mesh input tensor size (192×192).
  static const int mediaPipeFaceSize = 192;

  /// MediaPipe Hand Landmark input tensor size (224×224).
  static const int mediaPipeHandSize = 224;

  /// Scene classifier input tensor size (224×224).
  static const int sceneClassifierSize = 224;

  /// Outfit classifier input tensor size (224×224).
  static const int outfitClassifierSize = 224;

  // ────────────────────────────────────────────
  // Keypoint Counts
  // ────────────────────────────────────────────

  /// Number of keypoints in the MoveNet COCO skeleton.
  static const int moveNetKeypoints = 17;

  /// Number of keypoints in MediaPipe Pose (BlazePose).
  static const int mediaPipePoseKeypoints = 33;

  /// Number of landmarks in MediaPipe Face Mesh.
  static const int mediaPipeFaceLandmarks = 468;

  /// Number of landmarks in MediaPipe Hand.
  static const int mediaPipeHandLandmarks = 21;

  // ────────────────────────────────────────────
  // Confidence Thresholds
  // ────────────────────────────────────────────

  /// Minimum confidence for a valid pose detection.
  static const double poseConfidenceThreshold = 0.3;

  /// Minimum confidence for a valid face detection.
  static const double faceConfidenceThreshold = 0.5;

  /// Minimum confidence for a valid hand detection.
  static const double handConfidenceThreshold = 0.4;

  /// Minimum confidence for facial expression classification.
  static const double expressionConfidenceThreshold = 0.6;

  /// Minimum visibility score for a keypoint to be considered valid.
  static const double keypointVisibilityThreshold = 0.5;

  // ────────────────────────────────────────────
  // Scoring
  // ────────────────────────────────────────────

  /// Minimum score required to trigger auto-capture.
  static const double autoCapturScoreThreshold = 90.0;

  /// Maximum achievable pose score.
  static const double maxScore = 100.0;

  /// Minimum possible pose score.
  static const double minScore = 0.0;

  // ────────────────────────────────────────────
  // Stability
  // ────────────────────────────────────────────

  /// Number of consecutive frames used to evaluate pose stability.
  static const int stabilityFrameWindow = 15;

  /// Maximum normalized movement between frames to be considered stable.
  static const double stabilityMovementThreshold = 0.02;

  /// Duration the user must hold a stable pose before auto-capture.
  static const Duration autoCaptureStabilityDuration =
      Duration(seconds: 2);

  // ────────────────────────────────────────────
  // Temporal Smoothing
  // ────────────────────────────────────────────

  /// Exponential moving average alpha for score smoothing.
  ///
  /// Lower values produce smoother output but increase lag.
  static const double emaAlpha = 0.3;

  /// Number of frames in the sliding window for temporal smoothing.
  static const int smoothingWindowSize = 5;

  // ────────────────────────────────────────────
  // Frame Processing
  // ────────────────────────────────────────────

  /// Target FPS for ultra performance tier.
  static const int targetFpsUltra = 30;

  /// Target FPS for high performance tier.
  static const int targetFpsHigh = 30;

  /// Target FPS for medium performance tier.
  static const int targetFpsMedium = 15;

  /// Target FPS for low performance tier.
  static const int targetFpsLow = 10;

  /// Target FPS for minimal performance tier (battery saver).
  static const int targetFpsMinimal = 5;

  /// Maximum milliseconds allowed per frame processing cycle.
  static const int maxFrameBudgetMs = 33;

  // ────────────────────────────────────────────
  // Model Asset Paths
  // ────────────────────────────────────────────

  /// Asset path for MoveNet Lightning TFLite model.
  static const String moveNetLightningPath =
      'assets/models/movenet_lightning.tflite';

  /// Asset path for MoveNet Thunder TFLite model.
  static const String moveNetThunderPath =
      'assets/models/movenet_thunder.tflite';

  /// Asset path for pose classifier TFLite model.
  static const String poseClassifierPath =
      'assets/models/pose_classifier.tflite';

  /// Asset path for hand landmark TFLite model.
  static const String handLandmarkPath =
      'assets/models/hand_landmark.tflite';

  /// Asset path for facial expression classifier TFLite model.
  static const String expressionClassifierPath =
      'assets/models/expression_classifier.tflite';

  /// Asset path for scene classifier TFLite model.
  static const String sceneClassifierPath =
      'assets/models/scene_classifier.tflite';

  /// Asset path for outfit classifier TFLite model.
  static const String outfitClassifierPath =
      'assets/models/outfit_classifier.tflite';

  // ────────────────────────────────────────────
  // Coaching
  // ────────────────────────────────────────────

  /// Minimum interval between consecutive coaching instructions.
  static const Duration minInstructionInterval = Duration(seconds: 2);

  /// Cooldown period before the same instruction can be repeated.
  static const Duration instructionCooldown = Duration(seconds: 10);

  /// Maximum number of instructions shown in a single sequence.
  static const int maxInstructionsPerSequence = 3;
}
