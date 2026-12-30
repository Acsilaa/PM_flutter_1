import 'package:flutter/material.dart';

class AudioLine extends StatelessWidget {
  const AudioLine({
    super.key,
    required this.totalDuration,
    required this.position,
    required this.isPlaying,
  });

  final Duration totalDuration;
  final Duration position;
  final bool isPlaying;

  @override
  Widget build(BuildContext context) {
    final progress = totalDuration.inMicroseconds <= 0
        ? 0.0
        : (position.inMicroseconds / totalDuration.inMicroseconds).clamp(0.0, 1.0);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        return Stack(
          children: [
            Image.asset('images/line.png', width: width, fit: BoxFit.fill),
            if (totalDuration > Duration.zero)
              Positioned(
                left: (progress * width - 1).clamp(0.0, (width - 2).clamp(0.0, double.infinity)),
                top: 0,
                bottom: 0,
                child: Container(width: 2, color: isPlaying ? Colors.white : Colors.amber),
              ),
          ],
        );
      },
    );
  }
}
