import 'package:ecommerce2/color_app.dart';
import 'package:flutter/material.dart';

class CustomeDot extends StatelessWidget {
  final bool active;
  const CustomeDot({super.key, required this.active});
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 250),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: (active) ? ColorApp.color0000 : ColorApp.color7878,
      ),
      height: 10,
      width: (active) ? 30 : 10,
    );
  }
}