import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

class Forward extends StatelessWidget {
  const Forward({super.key});

  @override
  Widget build(BuildContext context) {
    return RotatedBox(quarterTurns: 2, child: SvgPicture.asset('images/fast.svg'));
  }
}