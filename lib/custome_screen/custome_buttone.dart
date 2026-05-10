import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class CustomeButtone extends StatelessWidget{
  final String title;
  final void Function() onpress;
  final Color textColor;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? width;
  const CustomeButtone({
    super.key , 
    required this.title , 
    required this.onpress ,
    required this.textColor,
    this.backgroundColor,
    this.borderColor,
    this.width
    });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor:  backgroundColor,
          padding: EdgeInsets.symmetric(vertical: 12.h , horizontal: 24.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.r)),
          ),
          side: BorderSide(
            color: borderColor?? Colors.transparent,
            width: 1.sp
          )
        ),
        onPressed: onpress, 
        child: Text(
          title , 
          style: TextStyle(color: textColor , 
          fontSize: 12.sp , 
          fontWeight: FontWeight.w400
          ),
        )
      ),
    );
  }
}