import 'package:material_ui/material_ui.dart';
import 'package:pm_flutter_1/components/PlayerControls.dart';
import 'package:pm_flutter_1/components/PlayerTop.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Scaffold(body: Center(
      child: Container( color: Color.fromARGB(255, 18, 74, 67),padding: EdgeInsets.all(20), child: Column(children: [
        PlayerTop(),
        PlayerControls(),
      ],),),
    ),),);
  }
}
