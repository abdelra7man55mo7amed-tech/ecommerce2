import 'package:ecommerce2/color_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomeAppbar extends StatelessWidget implements PreferredSizeWidget{
  final String title;
  final IconData? logOuticon;
  final void Function()? logOut; 
  const CustomeAppbar({super.key , required this.title , this.logOuticon , this.logOut});
  @override
  Widget build(BuildContext context) {
    return AppBar(
      iconTheme: IconThemeData(
        color: ColorApp.colorffff
      ),
      backgroundColor: ColorApp.color0A30,
      actionsPadding: EdgeInsets.all(10.w),
      title: Text(title , style: TextStyle(color: ColorApp.colorffff , fontSize: 22.sp),),
      actions: [
        IconButton(onPressed: logOut, icon: Icon(logOuticon , color: ColorApp.colorffff,))
      ],
    );
  }
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}