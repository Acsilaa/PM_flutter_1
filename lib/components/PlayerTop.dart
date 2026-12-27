import 'package:material_ui/material_ui.dart';

class PlayerTop extends StatelessWidget{
  const PlayerTop({super.key});

  @override
  Widget build(BuildContext context) {
    return Flexible(fit: FlexFit.tight, child: Container(decoration: BoxDecoration(color: Color(0x00000000), border: Border.all()), width: double.infinity,
                    child: Text("Top")));
  }
}