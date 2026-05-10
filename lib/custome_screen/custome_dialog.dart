import 'package:ecommerce2/color_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class CustomeDialog extends StatelessWidget {
  final String imagePath;
  final String title;
  final void Function()? onpress;
  const CustomeDialog({
    super.key,
    required this.imagePath,
    required this.title,
    this.onpress,
  });
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: ColorApp.colorffff,
      title: Lottie.asset(imagePath),
      content: Text(
        title,
        style: TextStyle(
          color: ColorApp.color0A30,
          fontSize: 25.sp,
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
      ),
      actions: [
        TextButton(
          onPressed: onpress,
          child: Text("Ok", style: TextStyle(color: ColorApp.color0A30)),
        ),
        TextButton(
          onPressed: (){
            Navigator.of(context).pop();
          },
          child: Text("Cancel", style: TextStyle(color: ColorApp.color0A30)),
        ),
      ],
    );
  }
}
