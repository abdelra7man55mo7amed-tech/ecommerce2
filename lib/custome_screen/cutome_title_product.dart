import 'package:ecommerce2/color_app.dart';
import 'package:flutter/material.dart';
class CutomeTitleProduct extends StatelessWidget{
  final String title;
  const CutomeTitleProduct({super.key , required this.title});
  @override
  Widget build(BuildContext context) {
    return Text(title , style: TextStyle(color: ColorApp.color0A30),);
  }
}