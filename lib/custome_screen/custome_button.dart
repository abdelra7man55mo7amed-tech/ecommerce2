import 'package:ecommerce2/color_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomeButton extends StatelessWidget {
  final String title;
  final void Function() onpress;
  const CustomeButton({super.key, required this.title, required this.onpress});
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return MaterialButton(
      color: ColorApp.colorffff,
      minWidth: width,
      padding: EdgeInsets.symmetric(vertical: 10.h , horizontal: 15.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10.r))
      ),
      onPressed: onpress,
      child: Text(title, style: TextStyle(color: ColorApp.color0A30)),
    );
  }
}
