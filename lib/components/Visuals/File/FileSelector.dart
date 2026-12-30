
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class Mp3PickerButton extends StatefulWidget {
  const Mp3PickerButton({super.key});

  @override
  State<Mp3PickerButton> createState() => _Mp3PickerButtonState();
}

class _Mp3PickerButtonState extends State<Mp3PickerButton> {
  String? selectedFileName;
  String? selectedFilePath;

  Future<void> pickMp3File() async {
    List<PlatformFile>? result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp3'],
    );

    if (result != null) {
      setState(() {
        selectedFileName = result.single.name;
        selectedFilePath = result.single.path;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton.icon(
          onPressed: pickMp3File,
          icon: const Icon(Icons.audio_file),
          label: const Text('Select MP3 file'),
        ),

        if (selectedFileName != null) ...[
          const SizedBox(height: 10),
          Text('Selected: $selectedFileName'),
        ],
      ],
    );
  }
}
