import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';

class Back extends StatelessWidget {
  const Back({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap, child: SvgPicture.asset('images/fast.svg'));
  }
}
