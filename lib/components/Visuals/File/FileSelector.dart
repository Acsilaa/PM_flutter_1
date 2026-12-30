import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class Mp3PickerButton extends StatelessWidget {
  const Mp3PickerButton({
    super.key,
    required this.selectedFile,
    required this.onSelected,
    required this.isLoading,
    required this.onError,
  });

  final PlatformFile? selectedFile;
  final ValueChanged<PlatformFile> onSelected;
  final bool isLoading;
  final ValueChanged<String> onError;

  Future<void> _pickFile() async {
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['mp3'],
      );
      if (file != null) onSelected(file);
    } catch (error) {
      onError('Could not select audio: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton.icon(
          onPressed: isLoading ? null : _pickFile,
          icon: const Icon(Icons.audio_file),
          label: Text(isLoading ? 'Loading audio…' : 'Select MP3 file'),
        ),
        if (selectedFile != null) ...[
          const SizedBox(height: 10),
          Text('Selected: ${selectedFile!.name}'),
        ],
      ],
    );
  }
}
