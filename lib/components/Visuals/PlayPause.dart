import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

class PlayPause extends StatelessWidget {
  const PlayPause(this.isPlaying, this.toggle, {super.key});

  final bool isPlaying;
  final dynamic toggle;

  @override
  Widget build(BuildContext context) {
    if (isPlaying) {
      return GestureDetector(
        onTap: () => {toggle()},
        child: SizedBox(height: 70, child: SvgPicture.asset('images/pause.svg')),
      );
    }
    return GestureDetector(
      onTap: () => {toggle()},
      child: SizedBox(height: 70, child: SvgPicture.asset('images/play.svg')),
    );
  }
}
