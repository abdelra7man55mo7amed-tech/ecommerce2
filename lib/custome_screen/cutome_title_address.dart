import 'package:ecommerce2/color_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CutomeTitleAddress extends StatelessWidget{
  final String title;
  const CutomeTitleAddress({super.key , required this.title});
  @override
  Widget build(BuildContext context) {
    return Text(title , style: TextStyle(color: ColorApp.color0A30 , fontSize: 22.sp),);
  }
}