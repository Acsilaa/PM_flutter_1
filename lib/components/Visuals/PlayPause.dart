import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

class PlayPause extends StatelessWidget {
  const PlayPause(this.isPlaying, {super.key});

  final bool isPlaying;

  @override
  Widget build(BuildContext context) {
    if (isPlaying) {
      return SizedBox(height: 70, child: SvgPicture.asset('images/play.svg'));
    }
    return SizedBox(height: 70, child: SvgPicture.asset('images/pause.svg'));
  }
}