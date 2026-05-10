import 'package:ecommerce2/color_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class CustomeTitle extends StatelessWidget{
  final String title;
  final Color textColor;
  const CustomeTitle({super.key , required this.title , required this.textColor});
  @override
  Widget build(BuildContext context) {
    return Text(
      title , style: TextStyle(
      color: textColor,
      fontSize: 32.sp,
      fontWeight: FontWeight.w700
    ),);
  }
}