import 'package:ecommerce2/color_app.dart';
import 'package:ecommerce2/custome_screen/custome_Height_space.dart';
import 'package:ecommerce2/custome_screen/custome_Title.dart';
import 'package:ecommerce2/custome_screen/custome_buttone.dart';
import 'package:ecommerce2/custome_screen/custome_icon_back_button.dart';
import 'package:ecommerce2/custome_screen/custome_loading.dart';
import 'package:ecommerce2/custome_screen/custome_subtitle.dart';
import 'package:ecommerce2/screens/login.dart';
import 'package:ecommerce2/screens/register.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class GetstaredScreen extends StatefulWidget {
  const GetstaredScreen({super.key});
  @override
  State<GetstaredScreen> createState() => _GetstaredScreen();
}

class _GetstaredScreen extends State<GetstaredScreen> {
  bool checkLoading = true;
  @override
  void initState() {
    showLoading();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorApp.colorffff,
      body:(checkLoading)? CustomeLoading(): Container(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            CustomeHeightSpace(height: 20),
            Align(
              alignment: Alignment.topLeft,
              child: CustomeIconBackButton(),
            ),
            CustomeHeightSpace(height: 60.h),
            CustomeTitle(title: "Welcome to UpTodo" , textColor: ColorApp.color0A30,),
            CustomeHeightSpace(height: 26.h),
            CustomeSubtitle(
              subTitle:
                  "Please login to your account or create new account to continue", textColor: ColorApp.color0A30,
            ),
            CustomeHeightSpace(height: 370.h),
            CustomeButtone(
              width: width,
              title: "LOGIN",
              onpress: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => Login()));
              },
              textColor: ColorApp.colorffff,
              backgroundColor: ColorApp.color0A30,
            ),
            CustomeHeightSpace(height: 40.h),
            CustomeButtone(
              width: width,
              title: "CREATE ACCOUNT",
              onpress: () {
                 Navigator.of(context).push(MaterialPageRoute(builder: (context) => Register()));
              },
              textColor: ColorApp.color0A30,
              backgroundColor: ColorApp.colorffff,
            ),
            CustomeHeightSpace(height: 60.h),
          ],
        ),
      ),
    );
  }
  void showLoading() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      checkLoading = false;
    });
  }
}
