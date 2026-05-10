import 'package:ecommerce2/color_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomeTextFormFiled extends StatelessWidget{
  final String title;
  final IconData icon;
  final Color? borderColor;
  final TextEditingController textEditingController;
  final String? Function(String?) valid;
  final TextInputType textInputType;
  const CustomeTextFormFiled({
    super.key,
    required this.title,
    required this.textEditingController,
    required this.valid,
    required this.icon,
    required this.textInputType,
    this.borderColor
  });
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(
        color:borderColor ?? Colors.white
      ),
      keyboardType: textInputType,
      controller: textEditingController,
      validator: valid,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: 10.h , horizontal: 20.w),
        suffixIcon: Icon(icon , color:borderColor ??Colors.white,),
        hint: Text(title , style: TextStyle(color: borderColor ??Colors.white,),),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor ??Colors.white),
          borderRadius: BorderRadius.all(Radius.circular(10.r))
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor ??Colors.white),
          borderRadius: BorderRadius.all(Radius.circular(10.r))
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor ??Colors.white),
          borderRadius: BorderRadius.all(Radius.circular(10.r))
        )
      ),
    );
  }
}