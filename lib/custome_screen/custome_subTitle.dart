import 'package:ecommerce2/color_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class CustomeSubtitle extends StatelessWidget{
  final String subTitle;
  final Color textColor;
  const CustomeSubtitle({super.key , required this.subTitle , required this.textColor});
  @override
  Widget build(BuildContext context) {
    return Text(
      subTitle , style: TextStyle(
      color: textColor,
      fontSize: 16.sp,
      fontWeight: FontWeight.w400
    ),
    textAlign: TextAlign.center,
    );
  }
}