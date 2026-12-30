import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:pm_flutter_1/components/Visuals/Back.dart';
import 'package:pm_flutter_1/components/Visuals/FastBack.dart';
import 'package:pm_flutter_1/components/Visuals/FastForward.dart';
import 'package:pm_flutter_1/components/Visuals/Forward.dart';
import 'package:pm_flutter_1/components/Visuals/PlayPause.dart';

class PlayerControls extends StatefulWidget {
  const PlayerControls({super.key});
  final initIsPlaying = false;

  @override
  State createState() => _ControlsState();
}

class _ControlsState extends State<PlayerControls> {
  late bool isPlaying;
  late File? file;

  void initState() {
    isPlaying = widget.initIsPlaying;
  }

  void togglePlay(){
    setState(() =>
      isPlaying = !isPlaying
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Color(0x00000000), border: Border.all()),
      width: double.infinity,
      height: 200,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 4,
        children: [
          FastBack(),
          Back(),
          PlayPause(isPlaying, togglePlay),
          Forward(),
          FastForward(),
        ],
      ),
    );
  }
}
