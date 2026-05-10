import 'package:ecommerce2/color_app.dart';
import 'package:ecommerce2/custome_screen/custome_Height_space.dart';
import 'package:ecommerce2/custome_screen/custome_Title.dart';
import 'package:ecommerce2/custome_screen/custome_button.dart';
import 'package:ecommerce2/custome_screen/custome_dialog.dart';
import 'package:ecommerce2/custome_screen/custome_icon_back_button.dart';
import 'package:ecommerce2/custome_screen/custome_image.dart';
import 'package:ecommerce2/custome_screen/custome_loading.dart';
import 'package:ecommerce2/custome_screen/custome_subTitle.dart';
import 'package:ecommerce2/custome_screen/custome_text_form_filed.dart';
import 'package:ecommerce2/screens/Home.dart';
import 'package:ecommerce2/screens/mainHome.dart';
import 'package:ecommerce2/screens/register.dart';
import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  const Login({super.key});
  @override
  State<Login> createState() => _Login();
}

class _Login extends State<Login> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  bool checkLoading = true;
  @override
  void initState() {
    showLoading();
    super.initState();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorApp.colorffff,
      body: (checkLoading)
          ? CustomeLoading()
          : ListView(
              children: [
                CustomeHeightSpace(height: 30.h),
                CustomeImage(
                  imagePath: "assets/imgs/Logo.png",
                  width: 150.w,
                  height: 150.h,
                ),
                CustomeHeightSpace(height: 30.h),
                Container(
                  padding: EdgeInsets.only(left: 10.w , top: 10.h , right: 10.w , bottom: 110.h),
                  width: width,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: ColorApp.color0A30,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.r),
                      topRight: Radius.circular(20.r),
                    ),
                  ),
                  child: Form(
                    key: formState,
                    child: Column(
                      children: [
                        CustomeHeightSpace(height: 50.h),
                        CustomeTitle(
                          title: "Get Started",
                          textColor: ColorApp.colorffff,
                        ),
                        CustomeHeightSpace(height: 8.h),
                        CustomeSubtitle(
                          subTitle: "Enter your details below",
                          textColor: ColorApp.colorffff,
                        ),
                        CustomeHeightSpace(height: 34.h),
                        CustomeTextFormFiled(
                          title: "Enter your email",
                          textEditingController: email,
                          valid: (value) {
                            if (value!.isEmpty) {
                              return "Email can not be empty";
                            }
                            if (!EmailValidator.validate(email.text)) {
                              return "Enter valid email";
                            }
                          },
                          icon: Icons.email,
                          textInputType: TextInputType.emailAddress,
                        ),
                        CustomeHeightSpace(height: 20.h),
                        CustomeTextFormFiled(
                          title: "Enter your password",
                          textEditingController: password,
                          valid: (value) {
                            if (value!.isEmpty) {
                              return "password can not be empty";
                            }
                          },
                          icon: Icons.visibility,
                          textInputType: TextInputType.visiblePassword,
                        ),
                        CustomeHeightSpace(height: 7.h),
                        Align(
                          alignment: AlignmentGeometry.centerRight,
                          child: TextButton(
                            onPressed: () async {
                              if (email.text == "") {
                                await showDialog(
                                  context: context,
                                  builder: (context) => CustomeDialog(
                                    imagePath: "assets/imgs/Fail.json",
                                    title: "You must Enter your emila",
                                    onpress: () {
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                );
                                return;
                              }
                              try {
                                await FirebaseAuth.instance
                                    .sendPasswordResetEmail(email: email.text);
                                await showDialog(
                                  context: context,
                                  builder: (context) => CustomeDialog(
                                    imagePath: "assets/imgs/success.json",
                                    title: "You must change password",
                                    onpress: () {
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                );
                              } catch (e) {
                                await showDialog(
                                  context: context,
                                  builder: (context) => CustomeDialog(
                                    imagePath: "assets/imgs/Fail.json",
                                    title: "You must enter valid email",
                                    onpress: () {
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                );
                              }
                            },
                            child: Text(
                              "Forget your password ? ",
                              style: TextStyle(color: ColorApp.colorffff),
                            ),
                          ),
                        ),
                        CustomeHeightSpace(height: 20.h),
                        CustomeButton(
                          title: "LOGIN",
                          onpress: () async {
                            if (formState.currentState!.validate()) {
                              try {
                                final credential = await FirebaseAuth.instance
                                    .signInWithEmailAndPassword(
                                      email: email.text,
                                      password: password.text,
                                    );
                                await FirebaseAuth.instance.currentUser!.reload();
                                User? user = FirebaseAuth.instance.currentUser;
                                if (user!.emailVerified && user != null) {
                                  await showDialog(
                                    context: context,
                                    builder: (context) => CustomeDialog(
                                      imagePath: "assets/imgs/success.json",
                                      title: "Success",
                                      onpress: () {
                                        Navigator.of(
                                          context,
                                        ).pushAndRemoveUntil(
                                          MaterialPageRoute(
                                            builder: (context) => MainHome(),
                                          ),
                                          (route) => false,
                                        );
                                      },
                                    ),
                                  );
                                } else {
                                  await showDialog(
                                    context: context,
                                    builder: (context) => CustomeDialog(
                                      imagePath: "assets/imgs/Fail.json",
                                      title: "you must verify your email",
                                      onpress: () {
                                        Navigator.of(context).pop();
                                      },
                                    ),
                                  );
                                }
                              } on FirebaseAuthException catch (e) {
                                if (e.code == 'invalid-credential') {
                                  await showDialog(
                                    context: context,
                                    builder: (context) => CustomeDialog(
                                      imagePath: "assets/imgs/Fail.json",
                                      title: "Email or password is wrong",
                                      onpress: () {
                                        Navigator.of(context).pop();
                                      },
                                    ),
                                  );
                                }
                              }
                            }
                          },
                        ),
                        CustomeHeightSpace(height: 20.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don't have an account? ",
                              style: TextStyle(color: ColorApp.colorffff),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => Register(),
                                  ),
                                );
                              },
                              child: Text(
                                "Register",
                                style: TextStyle(color: ColorApp.colorffff),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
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
