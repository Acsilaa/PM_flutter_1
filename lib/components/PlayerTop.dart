import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:pm_flutter_1/components/Visuals/AudioLine.dart';
import 'package:pm_flutter_1/components/Visuals/File/FileSelector.dart';

class PlayerTop extends StatelessWidget {
  const PlayerTop({
    super.key,
    required this.selectedFile,
    required this.isPlaying,
    required this.totalDuration,
    required this.position,
    required this.onFileSelected,
    required this.isLoading,
    required this.onError,
  });

  final PlatformFile? selectedFile;
  final bool isPlaying;
  final Duration totalDuration;
  final Duration position;
  final ValueChanged<PlatformFile> onFileSelected;
  final bool isLoading;
  final ValueChanged<String> onError;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Container(
        decoration: BoxDecoration(border: Border.all()),
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AudioLine(totalDuration: totalDuration, position: position, isPlaying: isPlaying),
            Mp3PickerButton(
              selectedFile: selectedFile,
              onSelected: onFileSelected,
              isLoading: isLoading,
              onError: onError,
            ),
          ],
        ),
      ),
    );
  }
}
