import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';
import 'dart:math' as math;
import '../config/game_theme.dart';

class ShieldTimerWidget extends StatefulWidget {
  final DateTime expiresAt;

  const ShieldTimerWidget({super.key, required this.expiresAt});

  @override
  State<ShieldTimerWidget> createState() => _ShieldTimerWidgetState();
}

class _ShieldTimerWidgetState extends State<ShieldTimerWidget>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  Duration _remaining = Duration.zero;
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
    _updateRemaining();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateRemaining();
    });
  }

  void _updateRemaining() {
    final now = DateTime.now();
    if (now.isBefore(widget.expiresAt)) {
      setState(() {
        _remaining = widget.expiresAt.difference(now);
      });
    } else {
      setState(() {
        _remaining = Duration.zero;
      });
      _timer?.cancel();
      _rotationController.stop();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_remaining.isNegative || _remaining == Duration.zero) {
      return const SizedBox.shrink();
    }

    final hours = _remaining.inHours;
    final minutes = _remaining.inMinutes.remainder(60);
    final totalMinutes = _remaining.inMinutes;
    final isLowTime = totalMinutes < 10;

    // Calculate progress (assuming 60 minutes max)
    final progress = (totalMinutes / 60).clamp(0.0, 1.0);

    return Stack(
      alignment: Alignment.center,
      children: [
        // Rotating ring animation
        AnimatedBuilder(
          animation: _rotationController,
          builder: (context, child) {
            return Transform.rotate(
              angle: _rotationController.value * 2 * math.pi,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: SweepGradient(
                    colors: [
                      isLowTime
                          ? GameColors.powerAccent.withOpacity(0.3)
                          : GameColors.shield.withOpacity(0.3),
                      isLowTime ? GameColors.powerAccent : GameColors.shield,
                      isLowTime
                          ? GameColors.powerAccent.withOpacity(0.3)
                          : GameColors.shield.withOpacity(0.3),
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            );
          },
        ),
        // Shield body
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: isLowTime
                ? GameColors.powerGradient
                : GameColors.shieldGradient,
            boxShadow: [
              BoxShadow(
                color: (isLowTime ? GameColors.powerAccent : GameColors.shield)
                    .withOpacity(0.5),
                blurRadius: 16,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.shield,
                color: Colors.white,
                size: isLowTime ? 18 : 20,
              ),
              const SizedBox(height: 2),
              Text(
                hours > 0 ? '${hours}h' : '${minutes}m',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
        // Progress indicator
        SizedBox(
          width: 55,
          height: 55,
          child: CircularProgressIndicator(
            value: progress,
            strokeWidth: 3,
            backgroundColor: Colors.transparent,
            valueColor: AlwaysStoppedAnimation<Color>(
              isLowTime
                  ? GameColors.powerAccent
                  : Colors.white.withOpacity(0.5),
            ),
          ),
        ),
      ],
    );
  }
}
