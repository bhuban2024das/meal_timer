import 'dart:math';
import 'package:flutter/material.dart';

class CircularTimer extends StatelessWidget {
  final double progress; // 0.0 → 1.0
  final String timeText;

  const CircularTimer({
    super.key,
    required this.progress,
    required this.timeText,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 300,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // OUTER GREY RING
          Container(
            width: 300,
            height: 300,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF9E9E9E),
            ),
          ),

          // INNER WHITE CIRCLE
          Container(
            width: 240,
            height: 240,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),

          // TICKS + GREEN PROGRESS
          CustomPaint(
            size: const Size(260, 260),
            painter: _TimerPainter(progress),
          ),

          // CENTER TEXT
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                timeText,
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "mins remaining",
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimerPainter extends CustomPainter {
  final double progress;

  _TimerPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;

    // GREEN PROGRESS ARC
    final arcPaint = Paint()
      ..color = const Color(0xFF4CAF50)
      ..strokeWidth = 12
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - 6),
      -pi / 2,
      2 * pi * progress,
      false,
      arcPaint,
    );

    // TICK MARKS
    final tickPaint = Paint()
      ..color = const Color(0xFF4CAF50)
      ..strokeWidth = 2;

    const tickCount = 60;
    for (int i = 0; i < tickCount; i++) {
      final angle = (2 * pi / tickCount) * i - pi / 2;
      final tickLength = i % 5 == 0 ? 14.0 : 8.0;

      final start = Offset(
        center.dx + (radius - 22) * cos(angle),
        center.dy + (radius - 22) * sin(angle),
      );

      final end = Offset(
        center.dx + (radius - 22 - tickLength) * cos(angle),
        center.dy + (radius - 22 - tickLength) * sin(angle),
      );

      canvas.drawLine(start, end, tickPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TimerPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
