import 'package:ecommerce2/color_app.dart';
import 'package:ecommerce2/custome_screen/custome_Height_space.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomeOnboardingScreen extends StatelessWidget {
  final String imagePath;
  final double width;
  final double height;
  final String title;
  final String subtitle;
  const CustomeOnboardingScreen({
    super.key,
    required this.imagePath,
    required this.width,
    required this.height,
    required this.title,
    required this.subtitle,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(imagePath, width: width, height: height),
        CustomeHeightSpace(height: 50),
        Text(
          title,
          style: TextStyle(
            color: ColorApp.color0000,
            fontSize: 32.sp,
            fontWeight: FontWeight.w900,
          ),
        ),
        CustomeHeightSpace(height: 42),
        Text(
          subtitle,
          style: TextStyle(
            color: ColorApp.color1616,
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
