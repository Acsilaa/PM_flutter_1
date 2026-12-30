import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';

class PlayPause extends StatelessWidget {
  const PlayPause(this.isPlaying, this.toggle, {super.key});

  final bool isPlaying;
  final VoidCallback toggle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: toggle,
      child: SizedBox(
        height: 70,
        child: SvgPicture.asset(isPlaying ? 'images/pause.svg' : 'images/play.svg'),
      ),
    );
  }
}
