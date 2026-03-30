import '../models/models.dart';

/// Predefined poses for exercises. Each pose uses PosePoint(x, y) normalized 0.0-1.0
class ExercisePoses {
  // ===== STANDING POSES =====
  static const standingStart = StickFigurePose(
    head: PosePoint(0.5, 0.08), neck: PosePoint(0.5, 0.14),
    leftShoulder: PosePoint(0.40, 0.17), rightShoulder: PosePoint(0.60, 0.17),
    leftElbow: PosePoint(0.36, 0.30), rightElbow: PosePoint(0.64, 0.30),
    leftHand: PosePoint(0.38, 0.42), rightHand: PosePoint(0.62, 0.42),
    hip: PosePoint(0.5, 0.45), leftKnee: PosePoint(0.43, 0.65),
    rightKnee: PosePoint(0.57, 0.65), leftFoot: PosePoint(0.40, 0.87),
    rightFoot: PosePoint(0.60, 0.87),
  );

  // ===== SQUAT =====
  static const squatStart = StickFigurePose(
    head: PosePoint(0.5, 0.08), neck: PosePoint(0.5, 0.14),
    leftShoulder: PosePoint(0.40, 0.17), rightShoulder: PosePoint(0.60, 0.17),
    leftElbow: PosePoint(0.33, 0.25), rightElbow: PosePoint(0.67, 0.25),
    leftHand: PosePoint(0.35, 0.15), rightHand: PosePoint(0.65, 0.15),
    hip: PosePoint(0.5, 0.42), leftKnee: PosePoint(0.42, 0.63),
    rightKnee: PosePoint(0.58, 0.63), leftFoot: PosePoint(0.38, 0.87),
    rightFoot: PosePoint(0.62, 0.87),
  );
  static const squatEnd = StickFigurePose(
    head: PosePoint(0.5, 0.25), neck: PosePoint(0.5, 0.31),
    leftShoulder: PosePoint(0.40, 0.34), rightShoulder: PosePoint(0.60, 0.34),
    leftElbow: PosePoint(0.33, 0.38), rightElbow: PosePoint(0.67, 0.38),
    leftHand: PosePoint(0.35, 0.30), rightHand: PosePoint(0.65, 0.30),
    hip: PosePoint(0.5, 0.55), leftKnee: PosePoint(0.33, 0.62),
    rightKnee: PosePoint(0.67, 0.62), leftFoot: PosePoint(0.38, 0.87),
    rightFoot: PosePoint(0.62, 0.87),
  );

  // ===== PUSH-UP =====
  static const pushupStart = StickFigurePose(
    head: PosePoint(0.22, 0.32), neck: PosePoint(0.27, 0.35),
    leftShoulder: PosePoint(0.30, 0.35), rightShoulder: PosePoint(0.30, 0.38),
    leftElbow: PosePoint(0.36, 0.30), rightElbow: PosePoint(0.36, 0.43),
    leftHand: PosePoint(0.36, 0.27), rightHand: PosePoint(0.36, 0.46),
    hip: PosePoint(0.55, 0.36), leftKnee: PosePoint(0.70, 0.37),
    rightKnee: PosePoint(0.70, 0.37), leftFoot: PosePoint(0.85, 0.38),
    rightFoot: PosePoint(0.85, 0.38),
  );
  static const pushupEnd = StickFigurePose(
    head: PosePoint(0.22, 0.48), neck: PosePoint(0.27, 0.50),
    leftShoulder: PosePoint(0.30, 0.50), rightShoulder: PosePoint(0.30, 0.53),
    leftElbow: PosePoint(0.28, 0.42), rightElbow: PosePoint(0.28, 0.60),
    leftHand: PosePoint(0.36, 0.38), rightHand: PosePoint(0.36, 0.64),
    hip: PosePoint(0.55, 0.50), leftKnee: PosePoint(0.70, 0.50),
    rightKnee: PosePoint(0.70, 0.50), leftFoot: PosePoint(0.85, 0.50),
    rightFoot: PosePoint(0.85, 0.50),
  );

  // ===== KNEE PUSH-UP =====
  static const kneePushupStart = StickFigurePose(
    head: PosePoint(0.22, 0.32), neck: PosePoint(0.27, 0.35),
    leftShoulder: PosePoint(0.30, 0.36), rightShoulder: PosePoint(0.30, 0.39),
    leftElbow: PosePoint(0.36, 0.31), rightElbow: PosePoint(0.36, 0.44),
    leftHand: PosePoint(0.36, 0.28), rightHand: PosePoint(0.36, 0.47),
    hip: PosePoint(0.50, 0.38), leftKnee: PosePoint(0.65, 0.60),
    rightKnee: PosePoint(0.65, 0.60), leftFoot: PosePoint(0.75, 0.68),
    rightFoot: PosePoint(0.75, 0.68),
  );
  static const kneePushupEnd = StickFigurePose(
    head: PosePoint(0.22, 0.48), neck: PosePoint(0.27, 0.50),
    leftShoulder: PosePoint(0.30, 0.50), rightShoulder: PosePoint(0.30, 0.53),
    leftElbow: PosePoint(0.26, 0.44), rightElbow: PosePoint(0.26, 0.60),
    leftHand: PosePoint(0.36, 0.42), rightHand: PosePoint(0.36, 0.62),
    hip: PosePoint(0.50, 0.52), leftKnee: PosePoint(0.65, 0.65),
    rightKnee: PosePoint(0.65, 0.65), leftFoot: PosePoint(0.75, 0.72),
    rightFoot: PosePoint(0.75, 0.72),
  );

  // ===== BENCH PRESS (lying) =====
  static const benchStart = StickFigurePose(
    head: PosePoint(0.18, 0.42), neck: PosePoint(0.24, 0.42),
    leftShoulder: PosePoint(0.28, 0.38), rightShoulder: PosePoint(0.28, 0.46),
    leftElbow: PosePoint(0.40, 0.30), rightElbow: PosePoint(0.40, 0.54),
    leftHand: PosePoint(0.52, 0.28), rightHand: PosePoint(0.52, 0.56),
    hip: PosePoint(0.50, 0.42), leftKnee: PosePoint(0.70, 0.55),
    rightKnee: PosePoint(0.70, 0.55), leftFoot: PosePoint(0.80, 0.72),
    rightFoot: PosePoint(0.80, 0.72),
  );
  static const benchEnd = StickFigurePose(
    head: PosePoint(0.18, 0.42), neck: PosePoint(0.24, 0.42),
    leftShoulder: PosePoint(0.28, 0.38), rightShoulder: PosePoint(0.28, 0.46),
    leftElbow: PosePoint(0.34, 0.30), rightElbow: PosePoint(0.34, 0.54),
    leftHand: PosePoint(0.38, 0.32), rightHand: PosePoint(0.38, 0.52),
    hip: PosePoint(0.50, 0.42), leftKnee: PosePoint(0.70, 0.55),
    rightKnee: PosePoint(0.70, 0.55), leftFoot: PosePoint(0.80, 0.72),
    rightFoot: PosePoint(0.80, 0.72),
  );

  // ===== BENT OVER ROW =====
  static const rowStart = StickFigurePose(
    head: PosePoint(0.30, 0.22), neck: PosePoint(0.35, 0.26),
    leftShoulder: PosePoint(0.38, 0.28), rightShoulder: PosePoint(0.38, 0.31),
    leftElbow: PosePoint(0.40, 0.40), rightElbow: PosePoint(0.40, 0.43),
    leftHand: PosePoint(0.42, 0.50), rightHand: PosePoint(0.42, 0.53),
    hip: PosePoint(0.58, 0.38), leftKnee: PosePoint(0.55, 0.60),
    rightKnee: PosePoint(0.62, 0.60), leftFoot: PosePoint(0.50, 0.87),
    rightFoot: PosePoint(0.66, 0.87),
  );
  static const rowEnd = StickFigurePose(
    head: PosePoint(0.30, 0.22), neck: PosePoint(0.35, 0.26),
    leftShoulder: PosePoint(0.38, 0.28), rightShoulder: PosePoint(0.38, 0.31),
    leftElbow: PosePoint(0.48, 0.26), rightElbow: PosePoint(0.48, 0.33),
    leftHand: PosePoint(0.42, 0.30), rightHand: PosePoint(0.42, 0.33),
    hip: PosePoint(0.58, 0.38), leftKnee: PosePoint(0.55, 0.60),
    rightKnee: PosePoint(0.62, 0.60), leftFoot: PosePoint(0.50, 0.87),
    rightFoot: PosePoint(0.66, 0.87),
  );

  // ===== SHOULDER PRESS (seated) =====
  static const shoulderPressStart = StickFigurePose(
    head: PosePoint(0.5, 0.10), neck: PosePoint(0.5, 0.16),
    leftShoulder: PosePoint(0.40, 0.19), rightShoulder: PosePoint(0.60, 0.19),
    leftElbow: PosePoint(0.32, 0.26), rightElbow: PosePoint(0.68, 0.26),
    leftHand: PosePoint(0.33, 0.18), rightHand: PosePoint(0.67, 0.18),
    hip: PosePoint(0.5, 0.45), leftKnee: PosePoint(0.40, 0.65),
    rightKnee: PosePoint(0.60, 0.65), leftFoot: PosePoint(0.38, 0.87),
    rightFoot: PosePoint(0.62, 0.87),
  );
  static const shoulderPressEnd = StickFigurePose(
    head: PosePoint(0.5, 0.12), neck: PosePoint(0.5, 0.18),
    leftShoulder: PosePoint(0.40, 0.21), rightShoulder: PosePoint(0.60, 0.21),
    leftElbow: PosePoint(0.38, 0.14), rightElbow: PosePoint(0.62, 0.14),
    leftHand: PosePoint(0.42, 0.05), rightHand: PosePoint(0.58, 0.05),
    hip: PosePoint(0.5, 0.45), leftKnee: PosePoint(0.40, 0.65),
    rightKnee: PosePoint(0.60, 0.65), leftFoot: PosePoint(0.38, 0.87),
    rightFoot: PosePoint(0.62, 0.87),
  );

  // ===== BICEP CURL =====
  static const curlStart = StickFigurePose(
    head: PosePoint(0.5, 0.08), neck: PosePoint(0.5, 0.14),
    leftShoulder: PosePoint(0.40, 0.17), rightShoulder: PosePoint(0.60, 0.17),
    leftElbow: PosePoint(0.38, 0.32), rightElbow: PosePoint(0.62, 0.32),
    leftHand: PosePoint(0.38, 0.45), rightHand: PosePoint(0.62, 0.45),
    hip: PosePoint(0.5, 0.45), leftKnee: PosePoint(0.44, 0.65),
    rightKnee: PosePoint(0.56, 0.65), leftFoot: PosePoint(0.42, 0.87),
    rightFoot: PosePoint(0.58, 0.87),
  );
  static const curlEnd = StickFigurePose(
    head: PosePoint(0.5, 0.08), neck: PosePoint(0.5, 0.14),
    leftShoulder: PosePoint(0.40, 0.17), rightShoulder: PosePoint(0.60, 0.17),
    leftElbow: PosePoint(0.38, 0.32), rightElbow: PosePoint(0.62, 0.32),
    leftHand: PosePoint(0.38, 0.20), rightHand: PosePoint(0.62, 0.20),
    hip: PosePoint(0.5, 0.45), leftKnee: PosePoint(0.44, 0.65),
    rightKnee: PosePoint(0.56, 0.65), leftFoot: PosePoint(0.42, 0.87),
    rightFoot: PosePoint(0.58, 0.87),
  );

  // ===== LATERAL RAISE =====
  static const lateralStart = StickFigurePose(
    head: PosePoint(0.5, 0.08), neck: PosePoint(0.5, 0.14),
    leftShoulder: PosePoint(0.40, 0.17), rightShoulder: PosePoint(0.60, 0.17),
    leftElbow: PosePoint(0.36, 0.30), rightElbow: PosePoint(0.64, 0.30),
    leftHand: PosePoint(0.38, 0.42), rightHand: PosePoint(0.62, 0.42),
    hip: PosePoint(0.5, 0.45), leftKnee: PosePoint(0.44, 0.65),
    rightKnee: PosePoint(0.56, 0.65), leftFoot: PosePoint(0.42, 0.87),
    rightFoot: PosePoint(0.58, 0.87),
  );
  static const lateralEnd = StickFigurePose(
    head: PosePoint(0.5, 0.08), neck: PosePoint(0.5, 0.14),
    leftShoulder: PosePoint(0.40, 0.17), rightShoulder: PosePoint(0.60, 0.17),
    leftElbow: PosePoint(0.25, 0.17), rightElbow: PosePoint(0.75, 0.17),
    leftHand: PosePoint(0.15, 0.17), rightHand: PosePoint(0.85, 0.17),
    hip: PosePoint(0.5, 0.45), leftKnee: PosePoint(0.44, 0.65),
    rightKnee: PosePoint(0.56, 0.65), leftFoot: PosePoint(0.42, 0.87),
    rightFoot: PosePoint(0.58, 0.87),
  );

  // ===== TRICEP PUSHDOWN =====
  static const pushdownStart = StickFigurePose(
    head: PosePoint(0.5, 0.08), neck: PosePoint(0.5, 0.14),
    leftShoulder: PosePoint(0.42, 0.17), rightShoulder: PosePoint(0.58, 0.17),
    leftElbow: PosePoint(0.44, 0.30), rightElbow: PosePoint(0.56, 0.30),
    leftHand: PosePoint(0.46, 0.24), rightHand: PosePoint(0.54, 0.24),
    hip: PosePoint(0.5, 0.45), leftKnee: PosePoint(0.44, 0.65),
    rightKnee: PosePoint(0.56, 0.65), leftFoot: PosePoint(0.42, 0.87),
    rightFoot: PosePoint(0.58, 0.87),
  );
  static const pushdownEnd = StickFigurePose(
    head: PosePoint(0.5, 0.08), neck: PosePoint(0.5, 0.14),
    leftShoulder: PosePoint(0.42, 0.17), rightShoulder: PosePoint(0.58, 0.17),
    leftElbow: PosePoint(0.44, 0.30), rightElbow: PosePoint(0.56, 0.30),
    leftHand: PosePoint(0.46, 0.42), rightHand: PosePoint(0.54, 0.42),
    hip: PosePoint(0.5, 0.45), leftKnee: PosePoint(0.44, 0.65),
    rightKnee: PosePoint(0.56, 0.65), leftFoot: PosePoint(0.42, 0.87),
    rightFoot: PosePoint(0.58, 0.87),
  );

  // ===== LUNGE =====
  static const lungeStart = StickFigurePose(
    head: PosePoint(0.45, 0.08), neck: PosePoint(0.45, 0.14),
    leftShoulder: PosePoint(0.38, 0.17), rightShoulder: PosePoint(0.52, 0.17),
    leftElbow: PosePoint(0.35, 0.30), rightElbow: PosePoint(0.55, 0.30),
    leftHand: PosePoint(0.36, 0.42), rightHand: PosePoint(0.54, 0.42),
    hip: PosePoint(0.45, 0.45), leftKnee: PosePoint(0.40, 0.65),
    rightKnee: PosePoint(0.50, 0.65), leftFoot: PosePoint(0.38, 0.87),
    rightFoot: PosePoint(0.52, 0.87),
  );
  static const lungeEnd = StickFigurePose(
    head: PosePoint(0.45, 0.18), neck: PosePoint(0.45, 0.24),
    leftShoulder: PosePoint(0.38, 0.27), rightShoulder: PosePoint(0.52, 0.27),
    leftElbow: PosePoint(0.35, 0.38), rightElbow: PosePoint(0.55, 0.38),
    leftHand: PosePoint(0.36, 0.48), rightHand: PosePoint(0.54, 0.48),
    hip: PosePoint(0.45, 0.52), leftKnee: PosePoint(0.30, 0.60),
    rightKnee: PosePoint(0.58, 0.70), leftFoot: PosePoint(0.28, 0.87),
    rightFoot: PosePoint(0.62, 0.87),
  );

  // ===== LAT PULLDOWN (seated) =====
  static const latPullStart = StickFigurePose(
    head: PosePoint(0.5, 0.15), neck: PosePoint(0.5, 0.21),
    leftShoulder: PosePoint(0.40, 0.24), rightShoulder: PosePoint(0.60, 0.24),
    leftElbow: PosePoint(0.30, 0.12), rightElbow: PosePoint(0.70, 0.12),
    leftHand: PosePoint(0.22, 0.06), rightHand: PosePoint(0.78, 0.06),
    hip: PosePoint(0.5, 0.50), leftKnee: PosePoint(0.40, 0.68),
    rightKnee: PosePoint(0.60, 0.68), leftFoot: PosePoint(0.38, 0.87),
    rightFoot: PosePoint(0.62, 0.87),
  );
  static const latPullEnd = StickFigurePose(
    head: PosePoint(0.5, 0.15), neck: PosePoint(0.5, 0.21),
    leftShoulder: PosePoint(0.40, 0.24), rightShoulder: PosePoint(0.60, 0.24),
    leftElbow: PosePoint(0.28, 0.30), rightElbow: PosePoint(0.72, 0.30),
    leftHand: PosePoint(0.35, 0.22), rightHand: PosePoint(0.65, 0.22),
    hip: PosePoint(0.5, 0.50), leftKnee: PosePoint(0.40, 0.68),
    rightKnee: PosePoint(0.60, 0.68), leftFoot: PosePoint(0.38, 0.87),
    rightFoot: PosePoint(0.62, 0.87),
  );

  // ===== PLANK (static hold) =====
  static const plankStart = StickFigurePose(
    head: PosePoint(0.20, 0.42), neck: PosePoint(0.25, 0.44),
    leftShoulder: PosePoint(0.28, 0.44), rightShoulder: PosePoint(0.28, 0.47),
    leftElbow: PosePoint(0.28, 0.52), rightElbow: PosePoint(0.28, 0.55),
    leftHand: PosePoint(0.30, 0.58), rightHand: PosePoint(0.30, 0.61),
    hip: PosePoint(0.55, 0.45), leftKnee: PosePoint(0.72, 0.46),
    rightKnee: PosePoint(0.72, 0.46), leftFoot: PosePoint(0.88, 0.47),
    rightFoot: PosePoint(0.88, 0.47),
  );
  static const plankEnd = StickFigurePose(
    head: PosePoint(0.20, 0.43), neck: PosePoint(0.25, 0.45),
    leftShoulder: PosePoint(0.28, 0.45), rightShoulder: PosePoint(0.28, 0.48),
    leftElbow: PosePoint(0.28, 0.53), rightElbow: PosePoint(0.28, 0.56),
    leftHand: PosePoint(0.30, 0.59), rightHand: PosePoint(0.30, 0.62),
    hip: PosePoint(0.55, 0.44), leftKnee: PosePoint(0.72, 0.45),
    rightKnee: PosePoint(0.72, 0.45), leftFoot: PosePoint(0.88, 0.46),
    rightFoot: PosePoint(0.88, 0.46),
  );

  // ===== CRUNCH (lying) =====
  static const crunchStart = StickFigurePose(
    head: PosePoint(0.22, 0.50), neck: PosePoint(0.28, 0.52),
    leftShoulder: PosePoint(0.32, 0.50), rightShoulder: PosePoint(0.32, 0.54),
    leftElbow: PosePoint(0.28, 0.46), rightElbow: PosePoint(0.28, 0.58),
    leftHand: PosePoint(0.24, 0.48), rightHand: PosePoint(0.24, 0.56),
    hip: PosePoint(0.55, 0.52), leftKnee: PosePoint(0.70, 0.38),
    rightKnee: PosePoint(0.70, 0.38), leftFoot: PosePoint(0.78, 0.55),
    rightFoot: PosePoint(0.78, 0.55),
  );
  static const crunchEnd = StickFigurePose(
    head: PosePoint(0.30, 0.38), neck: PosePoint(0.35, 0.42),
    leftShoulder: PosePoint(0.38, 0.42), rightShoulder: PosePoint(0.38, 0.46),
    leftElbow: PosePoint(0.34, 0.36), rightElbow: PosePoint(0.34, 0.50),
    leftHand: PosePoint(0.30, 0.38), rightHand: PosePoint(0.30, 0.48),
    hip: PosePoint(0.55, 0.52), leftKnee: PosePoint(0.70, 0.38),
    rightKnee: PosePoint(0.70, 0.38), leftFoot: PosePoint(0.78, 0.55),
    rightFoot: PosePoint(0.78, 0.55),
  );

  // ===== LEG RAISE (lying) =====
  static const legRaiseStart = StickFigurePose(
    head: PosePoint(0.18, 0.48), neck: PosePoint(0.24, 0.48),
    leftShoulder: PosePoint(0.28, 0.46), rightShoulder: PosePoint(0.28, 0.50),
    leftElbow: PosePoint(0.30, 0.42), rightElbow: PosePoint(0.30, 0.54),
    leftHand: PosePoint(0.32, 0.40), rightHand: PosePoint(0.32, 0.56),
    hip: PosePoint(0.50, 0.48), leftKnee: PosePoint(0.72, 0.48),
    rightKnee: PosePoint(0.72, 0.48), leftFoot: PosePoint(0.90, 0.48),
    rightFoot: PosePoint(0.90, 0.48),
  );
  static const legRaiseEnd = StickFigurePose(
    head: PosePoint(0.18, 0.48), neck: PosePoint(0.24, 0.48),
    leftShoulder: PosePoint(0.28, 0.46), rightShoulder: PosePoint(0.28, 0.50),
    leftElbow: PosePoint(0.30, 0.42), rightElbow: PosePoint(0.30, 0.54),
    leftHand: PosePoint(0.32, 0.40), rightHand: PosePoint(0.32, 0.56),
    hip: PosePoint(0.50, 0.48), leftKnee: PosePoint(0.58, 0.25),
    rightKnee: PosePoint(0.58, 0.25), leftFoot: PosePoint(0.62, 0.08),
    rightFoot: PosePoint(0.62, 0.08),
  );

  // ===== CALF RAISE =====
  static const calfStart = StickFigurePose(
    head: PosePoint(0.5, 0.08), neck: PosePoint(0.5, 0.14),
    leftShoulder: PosePoint(0.40, 0.17), rightShoulder: PosePoint(0.60, 0.17),
    leftElbow: PosePoint(0.36, 0.30), rightElbow: PosePoint(0.64, 0.30),
    leftHand: PosePoint(0.38, 0.42), rightHand: PosePoint(0.62, 0.42),
    hip: PosePoint(0.5, 0.45), leftKnee: PosePoint(0.44, 0.65),
    rightKnee: PosePoint(0.56, 0.65), leftFoot: PosePoint(0.42, 0.87),
    rightFoot: PosePoint(0.58, 0.87),
  );
  static const calfEnd = StickFigurePose(
    head: PosePoint(0.5, 0.04), neck: PosePoint(0.5, 0.10),
    leftShoulder: PosePoint(0.40, 0.13), rightShoulder: PosePoint(0.60, 0.13),
    leftElbow: PosePoint(0.36, 0.26), rightElbow: PosePoint(0.64, 0.26),
    leftHand: PosePoint(0.38, 0.38), rightHand: PosePoint(0.62, 0.38),
    hip: PosePoint(0.5, 0.41), leftKnee: PosePoint(0.44, 0.61),
    rightKnee: PosePoint(0.56, 0.61), leftFoot: PosePoint(0.44, 0.80),
    rightFoot: PosePoint(0.56, 0.80),
  );

  // ===== ROMANIAN DEADLIFT =====
  static const rdlStart = StickFigurePose(
    head: PosePoint(0.5, 0.08), neck: PosePoint(0.5, 0.14),
    leftShoulder: PosePoint(0.40, 0.17), rightShoulder: PosePoint(0.60, 0.17),
    leftElbow: PosePoint(0.38, 0.30), rightElbow: PosePoint(0.62, 0.30),
    leftHand: PosePoint(0.40, 0.42), rightHand: PosePoint(0.60, 0.42),
    hip: PosePoint(0.5, 0.45), leftKnee: PosePoint(0.44, 0.65),
    rightKnee: PosePoint(0.56, 0.65), leftFoot: PosePoint(0.42, 0.87),
    rightFoot: PosePoint(0.58, 0.87),
  );
  static const rdlEnd = StickFigurePose(
    head: PosePoint(0.30, 0.25), neck: PosePoint(0.35, 0.30),
    leftShoulder: PosePoint(0.38, 0.32), rightShoulder: PosePoint(0.42, 0.35),
    leftElbow: PosePoint(0.40, 0.45), rightElbow: PosePoint(0.44, 0.48),
    leftHand: PosePoint(0.42, 0.55), rightHand: PosePoint(0.46, 0.58),
    hip: PosePoint(0.60, 0.40), leftKnee: PosePoint(0.52, 0.62),
    rightKnee: PosePoint(0.62, 0.62), leftFoot: PosePoint(0.48, 0.87),
    rightFoot: PosePoint(0.60, 0.87),
  );

  // ===== HIP THRUST =====
  static const hipThrustStart = StickFigurePose(
    head: PosePoint(0.22, 0.30), neck: PosePoint(0.26, 0.34),
    leftShoulder: PosePoint(0.28, 0.35), rightShoulder: PosePoint(0.28, 0.38),
    leftElbow: PosePoint(0.32, 0.42), rightElbow: PosePoint(0.32, 0.45),
    leftHand: PosePoint(0.38, 0.48), rightHand: PosePoint(0.38, 0.51),
    hip: PosePoint(0.50, 0.55), leftKnee: PosePoint(0.68, 0.42),
    rightKnee: PosePoint(0.68, 0.42), leftFoot: PosePoint(0.78, 0.60),
    rightFoot: PosePoint(0.78, 0.60),
  );
  static const hipThrustEnd = StickFigurePose(
    head: PosePoint(0.22, 0.30), neck: PosePoint(0.26, 0.34),
    leftShoulder: PosePoint(0.28, 0.35), rightShoulder: PosePoint(0.28, 0.38),
    leftElbow: PosePoint(0.32, 0.42), rightElbow: PosePoint(0.32, 0.45),
    leftHand: PosePoint(0.38, 0.48), rightHand: PosePoint(0.38, 0.51),
    hip: PosePoint(0.50, 0.38), leftKnee: PosePoint(0.68, 0.38),
    rightKnee: PosePoint(0.68, 0.38), leftFoot: PosePoint(0.78, 0.60),
    rightFoot: PosePoint(0.78, 0.60),
  );

  // ===== OVERHEAD TRICEP =====
  static const overheadTricepStart = StickFigurePose(
    head: PosePoint(0.5, 0.12), neck: PosePoint(0.5, 0.18),
    leftShoulder: PosePoint(0.42, 0.21), rightShoulder: PosePoint(0.58, 0.21),
    leftElbow: PosePoint(0.46, 0.10), rightElbow: PosePoint(0.54, 0.10),
    leftHand: PosePoint(0.50, 0.18), rightHand: PosePoint(0.50, 0.18),
    hip: PosePoint(0.5, 0.45), leftKnee: PosePoint(0.44, 0.65),
    rightKnee: PosePoint(0.56, 0.65), leftFoot: PosePoint(0.42, 0.87),
    rightFoot: PosePoint(0.58, 0.87),
  );
  static const overheadTricepEnd = StickFigurePose(
    head: PosePoint(0.5, 0.12), neck: PosePoint(0.5, 0.18),
    leftShoulder: PosePoint(0.42, 0.21), rightShoulder: PosePoint(0.58, 0.21),
    leftElbow: PosePoint(0.46, 0.10), rightElbow: PosePoint(0.54, 0.10),
    leftHand: PosePoint(0.50, 0.03), rightHand: PosePoint(0.50, 0.03),
    hip: PosePoint(0.5, 0.45), leftKnee: PosePoint(0.44, 0.65),
    rightKnee: PosePoint(0.56, 0.65), leftFoot: PosePoint(0.42, 0.87),
    rightFoot: PosePoint(0.58, 0.87),
  );

  // ===== RUSSIAN TWIST (seated on floor) =====
  static const twistStart = StickFigurePose(
    head: PosePoint(0.35, 0.20), neck: PosePoint(0.38, 0.26),
    leftShoulder: PosePoint(0.34, 0.30), rightShoulder: PosePoint(0.42, 0.30),
    leftElbow: PosePoint(0.26, 0.38), rightElbow: PosePoint(0.38, 0.38),
    leftHand: PosePoint(0.24, 0.42), rightHand: PosePoint(0.36, 0.42),
    hip: PosePoint(0.50, 0.50), leftKnee: PosePoint(0.60, 0.35),
    rightKnee: PosePoint(0.60, 0.35), leftFoot: PosePoint(0.68, 0.45),
    rightFoot: PosePoint(0.68, 0.45),
  );
  static const twistEnd = StickFigurePose(
    head: PosePoint(0.55, 0.20), neck: PosePoint(0.52, 0.26),
    leftShoulder: PosePoint(0.48, 0.30), rightShoulder: PosePoint(0.56, 0.30),
    leftElbow: PosePoint(0.58, 0.38), rightElbow: PosePoint(0.62, 0.38),
    leftHand: PosePoint(0.64, 0.42), rightHand: PosePoint(0.68, 0.42),
    hip: PosePoint(0.50, 0.50), leftKnee: PosePoint(0.60, 0.35),
    rightKnee: PosePoint(0.60, 0.35), leftFoot: PosePoint(0.68, 0.45),
    rightFoot: PosePoint(0.68, 0.45),
  );

  // ===== CABLE ROW (seated) =====
  static const cableRowStart = StickFigurePose(
    head: PosePoint(0.35, 0.18), neck: PosePoint(0.38, 0.24),
    leftShoulder: PosePoint(0.40, 0.27), rightShoulder: PosePoint(0.40, 0.30),
    leftElbow: PosePoint(0.50, 0.28), rightElbow: PosePoint(0.50, 0.31),
    leftHand: PosePoint(0.60, 0.29), rightHand: PosePoint(0.60, 0.32),
    hip: PosePoint(0.42, 0.48), leftKnee: PosePoint(0.55, 0.40),
    rightKnee: PosePoint(0.55, 0.40), leftFoot: PosePoint(0.70, 0.35),
    rightFoot: PosePoint(0.70, 0.35),
  );
  static const cableRowEnd = StickFigurePose(
    head: PosePoint(0.35, 0.18), neck: PosePoint(0.38, 0.24),
    leftShoulder: PosePoint(0.40, 0.27), rightShoulder: PosePoint(0.40, 0.30),
    leftElbow: PosePoint(0.34, 0.34), rightElbow: PosePoint(0.34, 0.37),
    leftHand: PosePoint(0.40, 0.30), rightHand: PosePoint(0.40, 0.33),
    hip: PosePoint(0.42, 0.48), leftKnee: PosePoint(0.55, 0.40),
    rightKnee: PosePoint(0.55, 0.40), leftFoot: PosePoint(0.70, 0.35),
    rightFoot: PosePoint(0.70, 0.35),
  );

  /// Get poses for exercise by ID
  static (StickFigurePose, StickFigurePose) getPoses(String exerciseId) {
    switch (exerciseId) {
      case 'pushups': return (pushupStart, pushupEnd);
      case 'knee_pushups': return (kneePushupStart, kneePushupEnd);
      case 'bench_press': return (benchStart, benchEnd);
      case 'db_chest_press': return (benchStart, benchEnd);
      case 'incline_pushups': return (kneePushupStart, kneePushupEnd);
      case 'chest_press_machine': return (shoulderPressStart, shoulderPressEnd);
      case 'bent_over_rows': return (rowStart, rowEnd);
      case 'lat_pulldown': return (latPullStart, latPullEnd);
      case 'cable_rows': return (cableRowStart, cableRowEnd);
      case 'face_pulls': return (curlStart, curlEnd);
      case 'overhead_press': return (shoulderPressStart, shoulderPressEnd);
      case 'lateral_raises': return (lateralStart, lateralEnd);
      case 'arnold_press': return (shoulderPressStart, shoulderPressEnd);
      case 'bicep_curls': return (curlStart, curlEnd);
      case 'hammer_curls': return (curlStart, curlEnd);
      case 'tricep_pushdowns': return (pushdownStart, pushdownEnd);
      case 'overhead_tricep': return (overheadTricepStart, overheadTricepEnd);
      case 'bodyweight_squats': return (squatStart, squatEnd);
      case 'goblet_squats': return (squatStart, squatEnd);
      case 'lunges': return (lungeStart, lungeEnd);
      case 'leg_press': return (squatStart, squatEnd);
      case 'romanian_deadlift': return (rdlStart, rdlEnd);
      case 'calf_raises': return (calfStart, calfEnd);
      case 'leg_curls': return (legRaiseStart, legRaiseEnd);
      case 'leg_extensions': return (squatStart, squatEnd);
      case 'hip_thrusts': return (hipThrustStart, hipThrustEnd);
      case 'plank': return (plankStart, plankEnd);
      case 'crunches': return (crunchStart, crunchEnd);
      case 'leg_raises': return (legRaiseStart, legRaiseEnd);
      case 'russian_twists': return (twistStart, twistEnd);
      case 'bicycle_crunches': return (crunchStart, crunchEnd);
      default: return (standingStart, squatEnd);
    }
  }
}
