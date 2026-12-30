import 'package:flutter/material.dart';
import 'package:pm_flutter_1/components/Visuals/Back.dart';
import 'package:pm_flutter_1/components/Visuals/FastBack.dart';
import 'package:pm_flutter_1/components/Visuals/FastForward.dart';
import 'package:pm_flutter_1/components/Visuals/Forward.dart';
import 'package:pm_flutter_1/components/Visuals/PlayPause.dart';

class PlayerControls extends StatelessWidget {
  const PlayerControls({
    super.key,
    required this.isPlaying,
    required this.onPlayPause,
    required this.onBack,
    required this.onForward,
    required this.onStart,
    required this.onEnd,
  });

  final bool isPlaying;
  final VoidCallback onPlayPause;
  final VoidCallback onBack;
  final VoidCallback onForward;
  final VoidCallback onStart;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(border: Border.all()),
      width: double.infinity,
      height: 200,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 4,
        children: [
          FastBack(onTap: onStart),
          Back(onTap: onBack),
          PlayPause(isPlaying, onPlayPause),
          Forward(onTap: onForward),
          FastForward(onTap: onEnd),
        ],
      ),
    );
  }
}
