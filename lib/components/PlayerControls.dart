import 'package:material_ui/material_ui.dart';

class PlayerControls extends StatelessWidget{
  const PlayerControls({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(decoration: BoxDecoration(color: Color(0x00000000), border: Border.all()), width: double.infinity, height: 200,
                    child: Text("Controls"));
  }
}