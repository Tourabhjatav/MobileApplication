import 'package:flutter/material.dart';
import '../models/models.dart' as m;
import 'body_painter.dart';

class StickFigureAnimation extends StatefulWidget {
  final m.StickFigurePose startPose;
  final m.StickFigurePose endPose;
  final Color accentColor;
  final String equipment;
  final String exerciseName;

  const StickFigureAnimation({
    super.key,
    required this.startPose,
    required this.endPose,
    this.accentColor = const Color(0xFF22D3EE),
    this.equipment = 'Bodyweight',
    this.exerciseName = '',
  });

  @override
  State<StickFigureAnimation> createState() => _StickFigureAnimationState();
}

class _StickFigureAnimationState extends State<StickFigureAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isPaused = false;
  int _repCount = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.dismissed) {
        setState(() => _repCount++);
      }
    });
    _controller.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(StickFigureAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.exerciseName != widget.exerciseName) {
      _controller.reset();
      _repCount = 0;
      _isPaused = false;
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePause() {
    setState(() {
      _isPaused = !_isPaused;
      if (_isPaused) {
        _controller.stop();
      } else {
        _controller.repeat(reverse: true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: _togglePause,
          child: AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              final t = _animation.value;
              final currentPose = widget.startPose.lerp(widget.endPose, t);
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      widget.accentColor.withAlpha(12),
                      const Color(0xFF0A0E1A),
                      const Color(0xFF111827),
                    ],
                    stops: const [0.0, 0.6, 1.0],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: widget.accentColor.withAlpha(35)),
                ),
                child: Stack(
                  children: [
                    CustomPaint(
                      size: const Size(double.infinity, 320),
                      painter: RealisticBodyPainter(
                        pose: currentPose,
                        color: widget.accentColor,
                        progress: t,
                        equipment: widget.equipment,
                      ),
                    ),
                    // Phase indicator
                    Positioned(
                      top: 12,
                      left: 12,
                      child: _buildPill(
                        icon: t < 0.5
                            ? Icons.arrow_downward_rounded
                            : Icons.arrow_upward_rounded,
                        text: t < 0.5 ? 'LOWERING' : 'LIFTING',
                        color: widget.accentColor,
                      ),
                    ),
                    // Rep counter
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.black.withAlpha(140),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: widget.accentColor.withAlpha(40)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.repeat_rounded,
                                color: widget.accentColor, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              'REP $_repCount',
                              style: TextStyle(
                                color: widget.accentColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Pause overlay
                    Positioned(
                      top: 42,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withAlpha(100),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _isPaused
                                  ? Icons.play_arrow_rounded
                                  : Icons.pause_rounded,
                              color: Colors.white54,
                              size: 12,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              _isPaused ? 'PLAY' : 'PAUSE',
                              style: const TextStyle(
                                  color: Colors.white54,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Breathing cue
                    Positioned(
                      bottom: 14,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 600),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 7),
                          decoration: BoxDecoration(
                            color: t < 0.5
                                ? const Color(0xFF06B6D4).withAlpha(40)
                                : const Color(0xFFF97316).withAlpha(40),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: t < 0.5
                                  ? const Color(0xFF06B6D4).withAlpha(60)
                                  : const Color(0xFFF97316).withAlpha(60),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(t < 0.5 ? '🫁' : '💨',
                                  style: const TextStyle(fontSize: 16)),
                              const SizedBox(width: 6),
                              Text(
                                t < 0.5 ? 'BREATHE IN' : 'BREATHE OUT',
                                style: TextStyle(
                                  color: t < 0.5
                                      ? const Color(0xFF22D3EE)
                                      : const Color(0xFFFB923C),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        // Progress bar
        AnimatedBuilder(
          animation: _animation,
          builder: (context, _) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: _animation.value,
                minHeight: 4,
                backgroundColor: Colors.white.withAlpha(12),
                valueColor: AlwaysStoppedAnimation(widget.accentColor),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildPill(
      {required IconData icon, required String text, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(140),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withAlpha(40)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
