import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:ui' as ui;
import '../models/models.dart' as m;

/// Anatomically realistic human body painter.
///
/// Renders a professional fitness-poster style silhouette with:
/// - Proper muscle contours (deltoids, pecs, biceps, quads, calves)
/// - Skin-like gradient fills with edge lighting
/// - Anatomical proportions
/// - No cartoon features (no smiley face)
///
/// Same API as the original – drop-in replacement.
class RealisticBodyPainter extends CustomPainter {
  final m.StickFigurePose pose;
  final Color color;
  final double progress;
  final String equipment;
  final bool showGround;
  final bool showMovementArrows;
  final bool showMuscleGlow;
  final double lineScale;

  RealisticBodyPainter({
    required this.pose,
    required this.color,
    required this.progress,
    required this.equipment,
    this.showGround = true,
    this.showMovementArrows = true,
    this.showMuscleGlow = true,
    this.lineScale = 1.0,
  });

  Offset _p(m.PosePoint pt, Size size) =>
      Offset(pt.x * size.width, pt.y * size.height);

  @override
  void paint(Canvas canvas, Size size) {
    final head = _p(pose.head, size);
    final neck = _p(pose.neck, size);
    final lShoulder = _p(pose.leftShoulder, size);
    final rShoulder = _p(pose.rightShoulder, size);
    final lElbow = _p(pose.leftElbow, size);
    final rElbow = _p(pose.rightElbow, size);
    final lHand = _p(pose.leftHand, size);
    final rHand = _p(pose.rightHand, size);
    final hip = _p(pose.hip, size);
    final lKnee = _p(pose.leftKnee, size);
    final rKnee = _p(pose.rightKnee, size);
    final lFoot = _p(pose.leftFoot, size);
    final rFoot = _p(pose.rightFoot, size);

    // ---- Ground ----
    if (showGround) {
      _drawGround(canvas, size);
      _drawShadow(canvas, size, hip);
    }

    // ---- Ambient body glow ----
    final glowPaint = Paint()
      ..color = color.withAlpha(12)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 40 * lineScale);
    canvas.drawCircle(hip, 90 * lineScale, glowPaint);

    // ---- Render order: back limbs → torso → front limbs ----

    // Back arm (left – slightly darker for depth)
    _drawRealisticArm(canvas, lShoulder, lElbow, lHand, color.withAlpha(140), isBack: true);

    // Back leg (left)
    _drawRealisticLeg(canvas, hip, lKnee, lFoot, color.withAlpha(140), isBack: true);

    // ---- TORSO ----
    _drawRealisticTorso(canvas, neck, lShoulder, rShoulder, hip);

    // ---- Neck ----
    _drawNeck(canvas, head, neck, lShoulder, rShoulder);

    // Front leg (right)
    _drawRealisticLeg(canvas, hip, rKnee, rFoot, color, isBack: false);

    // Front arm (right)
    _drawRealisticArm(canvas, rShoulder, rElbow, rHand, color, isBack: false);

    // ---- HEAD ----
    _drawRealisticHead(canvas, head, neck);

    // ---- Muscle activation glow ----
    if (showMuscleGlow) {
      _drawMuscleGlow(canvas, rElbow, 12, progress);
      _drawMuscleGlow(canvas, lElbow, 10, progress);
      _drawMuscleGlow(canvas, rKnee, 14, progress);
      _drawMuscleGlow(canvas, lKnee, 12, progress);
    }

    // ---- Equipment ----
    _drawEquipment(canvas, size, lHand, rHand);

    // ---- Movement arrows ----
    if (showMovementArrows) {
      _drawMovementArrows(canvas, size);
    }
  }

  // =====================================================
  //  HEAD – Anatomical oval with jawline, no face details
  // =====================================================
  void _drawRealisticHead(Canvas canvas, Offset head, Offset neck) {
    final s = lineScale;
    final headRadius = 17.0 * s;

    // Determine head tilt angle from head-to-neck direction
    final headDir = (neck - head);
    final headAngle = math.atan2(headDir.dx, headDir.dy);

    // Head shadow
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(head.dx + 2 * s, head.dy + 2 * s),
        width: headRadius * 1.65,
        height: headRadius * 2.1,
      ),
      Paint()
        ..color = Colors.black.withAlpha(40)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 6 * s),
    );

    // Skull shape – slightly taller oval
    final skullRect = Rect.fromCenter(
      center: head,
      width: headRadius * 1.65,
      height: headRadius * 2.1,
    );

    // Base fill – dark body color
    final bodyFill = _bodyFillColor();
    canvas.drawOval(skullRect, Paint()..color = bodyFill);

    // Edge highlight – rim light effect
    canvas.drawOval(
      skullRect,
      Paint()
        ..color = color.withAlpha(90)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8 * s,
    );

    // Subtle inner highlight on top-left for 3D effect
    final highlightPaint = Paint()
      ..shader = ui.Gradient.radial(
        Offset(head.dx - 3 * s, head.dy - 5 * s),
        headRadius * 1.2,
        [color.withAlpha(25), Colors.transparent],
      );
    canvas.drawOval(skullRect, highlightPaint);

    // Jawline definition – subtle shadow under chin area
    final jawY = head.dy + headRadius * 0.7;
    final jawPath = Path()
      ..moveTo(head.dx - headRadius * 0.5, jawY)
      ..quadraticBezierTo(head.dx, jawY + 4 * s, head.dx + headRadius * 0.5, jawY);
    canvas.drawPath(
      jawPath,
      Paint()
        ..color = color.withAlpha(35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0 * s
        ..strokeCap = StrokeCap.round,
    );

    // Hair suggestion – subtle darker area on top
    final hairRect = Rect.fromCenter(
      center: Offset(head.dx, head.dy - headRadius * 0.35),
      width: headRadius * 1.5,
      height: headRadius * 0.9,
    );
    canvas.drawOval(
      hairRect,
      Paint()..color = _bodyFillColor().withAlpha(60),
    );

    // Eye line suggestion – very subtle, not cartoonish
    final eyeY = head.dy - 2 * s;
    canvas.drawLine(
      Offset(head.dx - 5 * s, eyeY),
      Offset(head.dx - 2 * s, eyeY),
      Paint()
        ..color = color.withAlpha(50)
        ..strokeWidth = 1.2 * s
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(head.dx + 2 * s, eyeY),
      Offset(head.dx + 5 * s, eyeY),
      Paint()
        ..color = color.withAlpha(50)
        ..strokeWidth = 1.2 * s
        ..strokeCap = StrokeCap.round,
    );
  }

  // =====================================================
  //  NECK with trapezius muscles
  // =====================================================
  void _drawNeck(Canvas canvas, Offset head, Offset neck, Offset lShoulder, Offset rShoulder) {
    final s = lineScale;
    final headRadius = 17.0 * s;
    final neckTop = Offset(head.dx, head.dy + headRadius * 0.85);
    final neckWidth = 8.0 * s;

    // Neck as tapered shape connecting head bottom to shoulders
    final neckPath = Path()
      ..moveTo(neckTop.dx - neckWidth * 0.6, neckTop.dy)
      ..lineTo(neckTop.dx + neckWidth * 0.6, neckTop.dy)
      // Trapezius flare to shoulders
      ..quadraticBezierTo(rShoulder.dx - 3 * s, neck.dy, rShoulder.dx, rShoulder.dy)
      ..lineTo(lShoulder.dx, lShoulder.dy)
      ..quadraticBezierTo(lShoulder.dx + 3 * s, neck.dy, neckTop.dx - neckWidth * 0.6, neckTop.dy)
      ..close();

    canvas.drawPath(neckPath, Paint()..color = _bodyFillColor());
    canvas.drawPath(
      neckPath,
      Paint()
        ..color = color.withAlpha(60)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2 * s
        ..strokeJoin = StrokeJoin.round,
    );

    // Sternocleidomastoid line (neck muscle definition)
    canvas.drawLine(
      Offset(neckTop.dx - 2 * s, neckTop.dy + 2 * s),
      Offset(neck.dx - 4 * s, neck.dy),
      Paint()
        ..color = color.withAlpha(20)
        ..strokeWidth = 0.8 * s,
    );
    canvas.drawLine(
      Offset(neckTop.dx + 2 * s, neckTop.dy + 2 * s),
      Offset(neck.dx + 4 * s, neck.dy),
      Paint()
        ..color = color.withAlpha(20)
        ..strokeWidth = 0.8 * s,
    );
  }

  // =====================================================
  //  TORSO – Anatomical chest/waist/abs
  // =====================================================
  void _drawRealisticTorso(Canvas canvas, Offset neck, Offset lShoulder, Offset rShoulder, Offset hip) {
    final s = lineScale;
    final shoulderWidth = (rShoulder - lShoulder).distance;

    // Deltoid cap offsets – shoulders are wider and rounded
    final deltoidBulge = 5.0 * s;
    final lDeltoid = Offset(lShoulder.dx - deltoidBulge, lShoulder.dy + 3 * s);
    final rDeltoid = Offset(rShoulder.dx + deltoidBulge, rShoulder.dy + 3 * s);

    // Waist (narrower than shoulders – V-taper)
    final waistWidth = shoulderWidth * 0.42;
    final waistY = hip.dy - (hip.dy - neck.dy) * 0.05;
    final waistLeft = Offset(hip.dx - waistWidth, waistY);
    final waistRight = Offset(hip.dx + waistWidth, waistY);

    // Chest width at pec line
    final chestY = neck.dy + (hip.dy - neck.dy) * 0.28;
    final chestHalfW = shoulderWidth * 0.45;

    // Build torso path with curves
    final torsoPath = Path()
      ..moveTo(lShoulder.dx, lShoulder.dy)
      // Left deltoid cap
      ..quadraticBezierTo(lDeltoid.dx, lDeltoid.dy, lShoulder.dx - 2 * s, chestY)
      // Left side – lat flare then waist taper
      ..quadraticBezierTo(
        lShoulder.dx - 3 * s,
        chestY + (waistY - chestY) * 0.4,
        waistLeft.dx,
        waistLeft.dy,
      )
      // Hip
      ..lineTo(hip.dx - waistWidth * 0.8, hip.dy + 3 * s)
      ..lineTo(hip.dx + waistWidth * 0.8, hip.dy + 3 * s)
      // Right side – waist to lat to shoulder
      ..lineTo(waistRight.dx, waistRight.dy)
      ..quadraticBezierTo(
        rShoulder.dx + 3 * s,
        chestY + (waistY - chestY) * 0.4,
        rShoulder.dx + 2 * s,
        chestY,
      )
      // Right deltoid cap
      ..quadraticBezierTo(rDeltoid.dx, rDeltoid.dy, rShoulder.dx, rShoulder.dy)
      // Across collar
      ..lineTo(lShoulder.dx, lShoulder.dy)
      ..close();

    // Torso fill – dark body
    canvas.drawPath(torsoPath, Paint()..color = _bodyFillColor());

    // Edge highlight
    canvas.drawPath(
      torsoPath,
      Paint()
        ..color = color.withAlpha(70)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8 * s
        ..strokeJoin = StrokeJoin.round,
    );

    // ---- Muscle definition lines ----

    // Pec line (chest split)
    final pecY = chestY - 2 * s;
    canvas.drawLine(
      Offset(hip.dx, neck.dy + 5 * s),
      Offset(hip.dx, pecY + 10 * s),
      Paint()
        ..color = color.withAlpha(25)
        ..strokeWidth = 0.8 * s,
    );

    // Pec underline curves
    final pecPath = Path()
      ..moveTo(hip.dx - 2 * s, pecY + 3 * s)
      ..quadraticBezierTo(hip.dx - chestHalfW * 0.7, pecY + 8 * s, lShoulder.dx + 3 * s, pecY);
    canvas.drawPath(
      pecPath,
      Paint()
        ..color = color.withAlpha(22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8 * s
        ..strokeCap = StrokeCap.round,
    );
    final pecPathR = Path()
      ..moveTo(hip.dx + 2 * s, pecY + 3 * s)
      ..quadraticBezierTo(hip.dx + chestHalfW * 0.7, pecY + 8 * s, rShoulder.dx - 3 * s, pecY);
    canvas.drawPath(
      pecPathR,
      Paint()
        ..color = color.withAlpha(22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8 * s
        ..strokeCap = StrokeCap.round,
    );

    // Ab definition – horizontal lines
    final absTop = chestY + 4 * s;
    final absBottom = hip.dy - 5 * s;
    final absCount = 3;
    for (int i = 1; i <= absCount; i++) {
      final y = absTop + (absBottom - absTop) * (i / (absCount + 1));
      final halfW = waistWidth * 0.55 * (1 - i * 0.08);
      canvas.drawLine(
        Offset(hip.dx - halfW, y),
        Offset(hip.dx + halfW, y),
        Paint()
          ..color = color.withAlpha(18)
          ..strokeWidth = 0.7 * s
          ..strokeCap = StrokeCap.round,
      );
    }

    // Linea alba (center ab line)
    canvas.drawLine(
      Offset(hip.dx, absTop - 3 * s),
      Offset(hip.dx, hip.dy),
      Paint()
        ..color = color.withAlpha(20)
        ..strokeWidth = 0.6 * s,
    );

    // 3D surface highlight on chest
    final chestHighlight = Paint()
      ..shader = ui.Gradient.radial(
        Offset(hip.dx - chestHalfW * 0.3, pecY - 2 * s),
        chestHalfW * 0.8,
        [color.withAlpha(15), Colors.transparent],
      );
    canvas.drawPath(torsoPath, chestHighlight);
  }

  // =====================================================
  //  ARM – Proper muscle contours
  // =====================================================
  void _drawRealisticArm(Canvas canvas, Offset shoulder, Offset elbow, Offset hand, Color armColor, {required bool isBack}) {
    final s = lineScale;

    // Upper arm: deltoid → bicep/tricep → elbow
    _drawMuscledLimb(
      canvas,
      shoulder,
      elbow,
      startWidth: 10.0 * s,
      midWidth: 11.0 * s,  // bicep bulge
      endWidth: 6.5 * s,
      fillColor: armColor,
      bulgeOffset: 0.4,  // bulge closer to middle-upper
    );

    // Forearm: elbow → wrist (tapers more)
    _drawMuscledLimb(
      canvas,
      elbow,
      hand,
      startWidth: 7.0 * s,
      midWidth: 7.5 * s,  // forearm bulge near elbow
      endWidth: 4.5 * s,
      fillColor: armColor,
      bulgeOffset: 0.3,
    );

    // Elbow joint
    _drawAnatomicalJoint(canvas, elbow, 5.0 * s, armColor);

    // Hand
    _drawRealisticHand(canvas, hand, elbow, armColor);
  }

  // =====================================================
  //  LEG – Quad sweep, calf shape
  // =====================================================
  void _drawRealisticLeg(Canvas canvas, Offset hip, Offset knee, Offset foot, Color legColor, {required bool isBack}) {
    final s = lineScale;

    // Thigh: hip → knee (quad sweep)
    _drawMuscledLimb(
      canvas,
      hip,
      knee,
      startWidth: 13.0 * s,
      midWidth: 14.5 * s,  // quad bulge
      endWidth: 8.0 * s,
      fillColor: legColor,
      bulgeOffset: 0.35,
    );

    // Calf: knee → ankle area (gastrocnemius shape)
    final anklePos = Offset(
      foot.dx + (knee.dx - foot.dx) * 0.05,
      foot.dy - 3 * s,
    );
    _drawMuscledLimb(
      canvas,
      knee,
      anklePos,
      startWidth: 8.5 * s,
      midWidth: 9.5 * s,  // calf bulge
      endWidth: 4.5 * s,
      fillColor: legColor,
      bulgeOffset: 0.3,
    );

    // Knee joint
    _drawAnatomicalJoint(canvas, knee, 6.0 * s, legColor);

    // Foot
    _drawRealisticFoot(canvas, foot, knee, legColor);
  }

  // =====================================================
  //  MUSCLED LIMB – Generic curved limb segment
  // =====================================================
  void _drawMuscledLimb(
    Canvas canvas,
    Offset start,
    Offset end, {
    required double startWidth,
    required double midWidth,
    required double endWidth,
    required Color fillColor,
    required double bulgeOffset,
  }) {
    final direction = end - start;
    final len = direction.distance;
    if (len < 1) return;

    final normal = Offset(-direction.dy / len, direction.dx / len);
    final midPoint = Offset(
      start.dx + direction.dx * bulgeOffset,
      start.dy + direction.dy * bulgeOffset,
    );

    // One side has the muscle bulge, the other is straighter
    final p1 = start + normal * (startWidth / 2);
    final p2 = start - normal * (startWidth / 2);
    final bulge1 = midPoint + normal * (midWidth / 2);
    final bulge2 = midPoint - normal * (midWidth / 2);
    final p3 = end + normal * (endWidth / 2);
    final p4 = end - normal * (endWidth / 2);

    final path = Path()
      ..moveTo(p1.dx, p1.dy)
      ..quadraticBezierTo(bulge1.dx, bulge1.dy, p3.dx, p3.dy)
      ..lineTo(p4.dx, p4.dy)
      ..quadraticBezierTo(bulge2.dx, bulge2.dy, p2.dx, p2.dy)
      ..close();

    // Body fill
    canvas.drawPath(path, Paint()..color = _bodyFillColor(alpha: fillColor.alpha));

    // Edge highlight / outline
    canvas.drawPath(
      path,
      Paint()
        ..color = fillColor.withAlpha((fillColor.alpha * 0.5).round().clamp(0, 255))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5 * lineScale
        ..strokeJoin = StrokeJoin.round,
    );

    // Subtle muscle definition center line
    canvas.drawLine(
      start,
      end,
      Paint()
        ..color = fillColor.withAlpha(15)
        ..strokeWidth = 0.7 * lineScale
        ..strokeCap = StrokeCap.round,
    );
  }

  // =====================================================
  //  ANATOMICAL JOINT – Subtle, not just a circle
  // =====================================================
  void _drawAnatomicalJoint(Canvas canvas, Offset pos, double radius, Color c) {
    final r = radius;
    // Joint fill
    canvas.drawCircle(pos, r, Paint()..color = _bodyFillColor(alpha: c.alpha));
    // Joint edge
    canvas.drawCircle(
      pos,
      r,
      Paint()
        ..color = c.withAlpha((c.alpha * 0.4).round().clamp(0, 255))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2 * lineScale,
    );
    // Subtle inner highlight
    canvas.drawCircle(
      Offset(pos.dx - 1 * lineScale, pos.dy - 1 * lineScale),
      r * 0.4,
      Paint()..color = c.withAlpha(20),
    );
  }

  // =====================================================
  //  REALISTIC HAND
  // =====================================================
  void _drawRealisticHand(Canvas canvas, Offset hand, Offset elbow, Color c) {
    final s = lineScale;
    final dir = (hand - elbow);
    final angle = math.atan2(dir.dy, dir.dx);

    // Palm shape
    final palmWidth = 6.0 * s;
    final palmLength = 8.0 * s;

    final palmCenter = Offset(
      hand.dx + math.cos(angle) * palmLength * 0.3,
      hand.dy + math.sin(angle) * palmLength * 0.3,
    );

    // Draw an oval palm
    canvas.save();
    canvas.translate(palmCenter.dx, palmCenter.dy);
    canvas.rotate(angle);

    final palmRect = Rect.fromCenter(
      center: Offset.zero,
      width: palmLength,
      height: palmWidth * 1.3,
    );
    canvas.drawOval(palmRect, Paint()..color = _bodyFillColor(alpha: c.alpha));
    canvas.drawOval(
      palmRect,
      Paint()
        ..color = c.withAlpha((c.alpha * 0.4).round().clamp(0, 255))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0 * s,
    );

    // Finger lines – 4 short strokes
    for (int i = 0; i < 4; i++) {
      final fy = -palmWidth * 0.45 + (palmWidth * 0.9 / 3) * i;
      canvas.drawLine(
        Offset(palmLength * 0.35, fy),
        Offset(palmLength * 0.35 + 4 * s, fy),
        Paint()
          ..color = c.withAlpha((c.alpha * 0.3).round().clamp(0, 255))
          ..strokeWidth = 1.2 * s
          ..strokeCap = StrokeCap.round,
      );
    }

    canvas.restore();
  }

  // =====================================================
  //  REALISTIC FOOT / SHOE
  // =====================================================
  void _drawRealisticFoot(Canvas canvas, Offset foot, Offset knee, Color c) {
    final s = lineScale;
    final dir = (foot - knee);
    final angle = math.atan2(dir.dy, dir.dx);

    // Shoe shape as rounded rectangle
    final shoeLength = 18.0 * s;
    final shoeHeight = 7.0 * s;

    // Direction the toe points (forward, slightly perpendicular to leg)
    final toeAngle = angle + math.pi / 2;
    final toeDir = Offset(math.cos(toeAngle), math.sin(toeAngle));

    final shoeCenter = Offset(
      foot.dx + toeDir.dx * shoeLength * 0.25,
      foot.dy + toeDir.dy * shoeLength * 0.25,
    );

    canvas.save();
    canvas.translate(shoeCenter.dx, shoeCenter.dy);
    canvas.rotate(toeAngle);

    final shoeRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset.zero,
        width: shoeLength,
        height: shoeHeight,
      ),
      Radius.circular(3 * s),
    );

    // Shoe fill
    canvas.drawRRect(shoeRect, Paint()..color = _bodyFillColor(alpha: c.alpha));

    // Shoe outline
    canvas.drawRRect(
      shoeRect,
      Paint()
        ..color = c.withAlpha((c.alpha * 0.45).round().clamp(0, 255))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5 * s
        ..strokeJoin = StrokeJoin.round,
    );

    // Sole line
    canvas.drawLine(
      Offset(-shoeLength * 0.4, shoeHeight * 0.35),
      Offset(shoeLength * 0.4, shoeHeight * 0.35),
      Paint()
        ..color = c.withAlpha((c.alpha * 0.25).round().clamp(0, 255))
        ..strokeWidth = 0.8 * s,
    );

    canvas.restore();
  }

  // =====================================================
  //  MUSCLE ACTIVATION GLOW
  // =====================================================
  void _drawMuscleGlow(Canvas canvas, Offset pos, double radius, double t) {
    final r = radius * lineScale;
    final intensity = (0.5 - (t - 0.5).abs()) * 2; // 0→1→0
    final pulseRadius = r + (5 * lineScale * intensity);
    canvas.drawCircle(
      pos,
      pulseRadius,
      Paint()
        ..color = color.withAlpha((15 + 20 * intensity).round())
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 10 * lineScale),
    );
  }

  // =====================================================
  //  GROUND + SHADOW
  // =====================================================
  void _drawGround(Canvas canvas, Size size) {
    final groundY = size.height * 0.93;
    final s = lineScale;

    // Main ground line
    canvas.drawLine(
      Offset(size.width * 0.05, groundY),
      Offset(size.width * 0.95, groundY),
      Paint()
        ..color = Colors.white.withAlpha(25)
        ..strokeWidth = 1.2 * s,
    );

    // Ticks
    for (double x = 0.1; x <= 0.9; x += 0.08) {
      canvas.drawLine(
        Offset(size.width * x, groundY),
        Offset(size.width * x, groundY + 3 * s),
        Paint()
          ..color = Colors.white.withAlpha(12)
          ..strokeWidth = 0.8 * s,
      );
    }
  }

  void _drawShadow(Canvas canvas, Size size, Offset hip) {
    final groundY = size.height * 0.93;
    final s = lineScale;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(hip.dx, groundY),
        width: 70 * s,
        height: 10 * s,
      ),
      Paint()
        ..color = Colors.black.withAlpha(35)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 14 * s),
    );
  }

  // =====================================================
  //  MOVEMENT ARROWS
  // =====================================================
  void _drawMovementArrows(Canvas canvas, Size size) {
    final arrowColor = color.withAlpha(70);
    final s = lineScale;
    final arrowPaint = Paint()
      ..color = arrowColor
      ..strokeWidth = 2.0 * s
      ..strokeCap = StrokeCap.round;

    final arrowX = size.width * 0.90;

    if (progress < 0.5) {
      final arrowY = size.height * 0.35;
      final len = 28.0 * s;
      canvas.drawLine(Offset(arrowX, arrowY), Offset(arrowX, arrowY + len), arrowPaint);
      canvas.drawLine(Offset(arrowX, arrowY + len), Offset(arrowX - 6 * s, arrowY + len - 8 * s), arrowPaint);
      canvas.drawLine(Offset(arrowX, arrowY + len), Offset(arrowX + 6 * s, arrowY + len - 8 * s), arrowPaint);
    } else {
      final arrowY = size.height * 0.35;
      final len = 28.0 * s;
      canvas.drawLine(Offset(arrowX, arrowY + len), Offset(arrowX, arrowY), arrowPaint);
      canvas.drawLine(Offset(arrowX, arrowY), Offset(arrowX - 6 * s, arrowY + 8 * s), arrowPaint);
      canvas.drawLine(Offset(arrowX, arrowY), Offset(arrowX + 6 * s, arrowY + 8 * s), arrowPaint);
    }
  }

  // =====================================================
  //  EQUIPMENT (same as original)
  // =====================================================
  void _drawEquipment(Canvas canvas, Size size, Offset lHand, Offset rHand) {
    final s = lineScale;
    final equipStroke = Paint()
      ..color = Colors.white.withAlpha(200)
      ..strokeWidth = 2.5 * s
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final plateColor = Paint()
      ..color = Colors.white.withAlpha(100)
      ..style = PaintingStyle.fill;

    switch (equipment.toLowerCase()) {
      case 'dumbbells':
        _drawDumbbell(canvas, lHand, equipStroke, plateColor);
        _drawDumbbell(canvas, rHand, equipStroke, plateColor);
        break;
      case 'barbell':
        canvas.drawLine(
          Offset(lHand.dx - 20 * s, lHand.dy),
          Offset(rHand.dx + 20 * s, rHand.dy),
          equipStroke..strokeWidth = 3 * s,
        );
        _drawPlate(canvas, Offset(lHand.dx - 18 * s, lHand.dy), plateColor, equipStroke);
        _drawPlate(canvas, Offset(lHand.dx - 24 * s, lHand.dy), plateColor, equipStroke);
        _drawPlate(canvas, Offset(rHand.dx + 18 * s, rHand.dy), plateColor, equipStroke);
        _drawPlate(canvas, Offset(rHand.dx + 24 * s, rHand.dy), plateColor, equipStroke);
        break;
      case 'cable':
        final cablePaint = Paint()
          ..color = Colors.white.withAlpha(80)
          ..strokeWidth = 1.5 * s
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(rHand, Offset(size.width * 0.85, 8 * s), cablePaint);
        canvas.drawCircle(
          Offset(size.width * 0.85, 8 * s),
          5 * s,
          Paint()
            ..color = Colors.white.withAlpha(60)
            ..style = PaintingStyle.fill,
        );
        break;
      case 'machine':
        final machinePaint = Paint()
          ..color = Colors.white.withAlpha(20)
          ..strokeWidth = 2 * s
          ..style = PaintingStyle.stroke;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(size.width * 0.08, size.height * 0.08, size.width * 0.84, size.height * 0.82),
            Radius.circular(8 * s),
          ),
          machinePaint,
        );
        break;
    }
  }

  void _drawDumbbell(Canvas canvas, Offset pos, Paint stroke, Paint platePaint) {
    final s = lineScale;
    canvas.drawLine(
      Offset(pos.dx - 12 * s, pos.dy),
      Offset(pos.dx + 12 * s, pos.dy),
      stroke..strokeWidth = 2.5 * s,
    );
    // Left plate
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(pos.dx - 12 * s, pos.dy), width: 6 * s, height: 16 * s),
        Radius.circular(2 * s),
      ),
      platePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(pos.dx - 12 * s, pos.dy), width: 6 * s, height: 16 * s),
        Radius.circular(2 * s),
      ),
      stroke..strokeWidth = 1 * s,
    );
    // Right plate
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(pos.dx + 12 * s, pos.dy), width: 6 * s, height: 16 * s),
        Radius.circular(2 * s),
      ),
      platePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(pos.dx + 12 * s, pos.dy), width: 6 * s, height: 16 * s),
        Radius.circular(2 * s),
      ),
      stroke..strokeWidth = 1 * s,
    );
  }

  void _drawPlate(Canvas canvas, Offset pos, Paint fill, Paint stroke) {
    final s = lineScale;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: pos, width: 6 * s, height: 22 * s),
        Radius.circular(2 * s),
      ),
      fill,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: pos, width: 6 * s, height: 22 * s),
        Radius.circular(2 * s),
      ),
      stroke..strokeWidth = 1 * s,
    );
  }

  // =====================================================
  //  HELPERS
  // =====================================================

  /// Dark body fill – slightly varies based on accent color
  Color _bodyFillColor({int alpha = 255}) {
    // A dark, warm-toned body fill that picks up a hint of the accent color
    return Color.fromARGB(
      alpha.clamp(0, 255),
      20 + (color.red * 0.06).round(),
      18 + (color.green * 0.06).round(),
      22 + (color.blue * 0.06).round(),
    );
  }

  @override
  bool shouldRepaint(covariant RealisticBodyPainter oldDelegate) => true;
}
