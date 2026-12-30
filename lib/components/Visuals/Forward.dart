import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';

class Forward extends StatelessWidget {
  const Forward({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap, child: RotatedBox(quarterTurns: 2, child: SvgPicture.asset('images/fast.svg')));
  }
}
