import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class CustomeImage extends StatelessWidget{
  final String imagePath;
  final double width;
  final double height;
  final BoxFit? fitImage;
  const CustomeImage({
  super.key , 
  required this.imagePath , 
  required this.width , 
  required this.height,
  this.fitImage
  });
  @override
  Widget build(BuildContext context) {
    return Image.asset(imagePath , width: width.w,height: height.h,fit: fitImage,);
  }
}