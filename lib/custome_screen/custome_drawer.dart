import 'package:ecommerce2/color_app.dart';
import 'package:flutter/material.dart';

class CustomeDrawer extends StatelessWidget{
  final String title;
  final IconData icon;
  final void Function() onpress;
  const CustomeDrawer({super.key , required this.title , required this.icon , required this.onpress});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child:  InkWell(
        onTap: onpress,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title , style: TextStyle(color: ColorApp.colorffff),),
            Icon(icon , color: ColorApp.colorffff,)
          ],
        ),
      ),
    );
  }
}