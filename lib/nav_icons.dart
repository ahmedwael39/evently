import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

// ignore: must_be_immutable
class NavIcons extends StatelessWidget {
  String image;
  NavIcons({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset('assets/icons/$image',width: 24,height: 24,);
  }
}
