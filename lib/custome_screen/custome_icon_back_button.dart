import 'package:ecommerce2/color_app.dart';
import 'package:flutter/material.dart';

class CustomeIconBackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: ColorApp.color0A30,
      child: IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: Icon(Icons.arrow_back, color: ColorApp.colorffff),
      ),
    );
  }
}
