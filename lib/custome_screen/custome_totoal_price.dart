import 'package:ecommerce2/color_app.dart';
import 'package:flutter/material.dart';

class CustomeTotoalPrice extends StatelessWidget{
  final String price;
  const CustomeTotoalPrice({super.key , required this.price});
  @override
  Widget build(BuildContext context) {
    return Text(price , style: TextStyle(color: ColorApp.color0A30),);
  }
}