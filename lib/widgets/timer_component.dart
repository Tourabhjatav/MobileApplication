import 'package:flutter/material.dart';
import 'dart:async';
import '../theme/app_theme.dart';

class TimerComponent extends StatefulWidget {
  final int initialSeconds;
  final VoidCallback? onComplete;
  final bool autoStart;

  const TimerComponent({
    super.key,
    required this.initialSeconds,
    this.onComplete,
    this.autoStart = false,
  });

  @override
  State<TimerComponent> createState() => _TimerComponentState();
}

class _TimerComponentState extends State<TimerComponent>
    with SingleTickerProviderStateMixin {
  late int _remainingSeconds;
  Timer? _timer;
  bool _isRunning = false;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.initialSeconds;
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    if (widget.autoStart) _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  void _startTimer() {
    if (_isRunning) return;
    setState(() => _isRunning = true);
    _pulseController.repeat(reverse: true);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      } else {
        _stopTimer();
        widget.onComplete?.call();
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _pulseController.stop();
    setState(() => _isRunning = false);
  }

  void _resetTimer() {
    _stopTimer();
    setState(() => _remainingSeconds = widget.initialSeconds);
  }

  String get _timerDisplay {
    final minutes = _remainingSeconds ~/ 60;
    final seconds = _remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  double get _progress {
    if (widget.initialSeconds == 0) return 0;
    return 1.0 - (_remainingSeconds / widget.initialSeconds);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _isRunning
              ? AppTheme.cyan500.withOpacity(0.3)
              : Colors.white.withOpacity(0.05),
        ),
      ),
      child: Column(
        children: [
          const Text(
            'REST TIMER',
            style: TextStyle(
              color: AppTheme.textTertiary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: 140,
            height: 140,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 140,
                  height: 140,
                  child: CircularProgressIndicator(
                    value: 1.0,
                    strokeWidth: 6,
                    color: AppTheme.darkSurfaceLight,
                  ),
                ),
                SizedBox(
                  width: 140,
                  height: 140,
                  child: CircularProgressIndicator(
                    value: _progress,
                    strokeWidth: 6,
                    color: _remainingSeconds <= 5 ? AppTheme.red500 : AppTheme.cyan500,
                    strokeCap: StrokeCap.round,
                  ),
                ),
                AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _isRunning && _remainingSeconds <= 5
                          ? 1.0 + (_pulseController.value * 0.1)
                          : 1.0,
                      child: Text(
                        _timerDisplay,
                        style: TextStyle(
                          color: _remainingSeconds <= 5
                              ? AppTheme.red400
                              : AppTheme.textPrimary,
                          fontSize: 36,
                          fontWeight: FontWeight.w700,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (!_isRunning)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [30, 60, 90, 120].map((sec) {
                final isSelected = _remainingSeconds == sec;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: GestureDetector(
                    onTap: () => setState(() => _remainingSeconds = sec),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppTheme.cyan500.withOpacity(0.2)
                            : AppTheme.darkSurfaceLight,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isSelected ? AppTheme.cyan500 : Colors.transparent,
                        ),
                      ),
                      child: Text(
                        '${sec}s',
                        style: TextStyle(
                          color: isSelected ? AppTheme.cyan400 : AppTheme.textSecondary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildControlButton(
                icon: _isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: AppTheme.cyan500,
                onTap: _isRunning ? _stopTimer : _startTimer,
              ),
              const SizedBox(width: 16),
              _buildControlButton(
                icon: Icons.refresh_rounded,
                color: AppTheme.textTertiary,
                onTap: _resetTimer,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          shape: BoxShape.circle,
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Icon(icon, color: color, size: 24),
      ),
    );
  }
}
