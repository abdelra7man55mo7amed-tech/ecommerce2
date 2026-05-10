import 'package:ecommerce2/color_app.dart';
import 'package:ecommerce2/custome_screen/custome_Height_space.dart';
import 'package:ecommerce2/custome_screen/custome_buttone.dart';
import 'package:ecommerce2/custome_screen/custome_indactor.dart';
import 'package:ecommerce2/custome_screen/custome_onboarding_screen.dart';
import 'package:ecommerce2/screens/Home.dart';
import 'package:ecommerce2/screens/getStared_screen.dart';
import 'package:ecommerce2/screens/login.dart';
import 'package:ecommerce2/screens/mainHome.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomeHelp extends StatefulWidget {
  @override
  State<CustomeHelp> createState() => _CustomeHelp();
}

class _CustomeHelp extends State<CustomeHelp> {
  PageController pageController = PageController();
  int currentIndex = 0;
  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorApp.colorffff,
      body: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            CustomeHeightSpace(height: 25.h),
            Expanded(
              child: PageView(
                controller: pageController,
                onPageChanged: (value) {
                  setState(() {
                    currentIndex = value;
                  });
                },
                children: [
                  CustomeOnboardingScreen(
                    imagePath: "assets/imgs/oboardingOne.png",
                    width: 367.5,
                    height: 273.83,
                    title: "Manage your tasks",
                    subtitle:
                        "You can easily manage all of your daily tasks in DoMe for free",
                  ),
                  CustomeOnboardingScreen(
                    imagePath: "assets/imgs/onboradingTwo.png",
                    width: 397.25,
                    height: 296,
                    title: "Create daily routine",
                    subtitle:
                        "In Uptodo  you can create your personalized routine to stay productive",
                  ),
                  CustomeOnboardingScreen(
                    imagePath: "assets/imgs/onboardingThree.png",
                    width: 347.6,
                    height: 259,
                    title: "Orgonaize your tasks",
                    subtitle:
                        "You can organize your daily tasks by adding your tasks into separate categories",
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomeDot(active: currentIndex == 0),
                SizedBox(width: 5.w),
                CustomeDot(active: currentIndex == 1),
                SizedBox(width: 5.w),
                CustomeDot(active: currentIndex == 2),
              ],
            ),
            CustomeHeightSpace(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomeButtone(
                  title: "BACK",
                  onpress: () {
                    pageController.animateToPage(
                      currentIndex - 1,
                      duration: Duration(milliseconds: 250),
                      curve: Curves.ease,
                    );
                  },
                  textColor: ColorApp.color0A30,
                  backgroundColor: Colors.white,
                ),
                CustomeButtone(
                  title: (currentIndex == 2) ? "Get Started" : "Next",
                  onpress: (currentIndex == 2)
                      ? () async {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => MainHome(),
                            ),
                          );
                        }
                      : () {
                          pageController.animateToPage(
                            currentIndex + 1,
                            duration: Duration(milliseconds: 250),
                            curve: Curves.ease,
                          );
                        },
                  textColor: ColorApp.colorffff,
                  backgroundColor: ColorApp.color0A30,
                ),
              ],
            ),
            CustomeHeightSpace(height: 60.h),
          ],
        ),
      ),
    );
  }
}