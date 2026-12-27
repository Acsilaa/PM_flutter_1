import 'package:material_ui/material_ui.dart';

class AudioLine extends StatelessWidget {
  const AudioLine(double totalDuration, double currentDuration, bool isPlaying, {super.key});

  @override
  Widget build(BuildContext context) {
    return const Image(image: AssetImage('images/line.png'));
  }
}