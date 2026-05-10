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
import 'package:ecommerce2/screens/login.dart';
import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class Register extends StatefulWidget {
  const Register({super.key});
  @override
  State<Register> createState() => _Register();
}

class _Register extends State<Register> {
  TextEditingController name = TextEditingController();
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
    name.dispose();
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
                CustomeHeightSpace(height: 50.h),
                Container(
                  margin: EdgeInsets.only(left: 10.w),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: CustomeIconBackButton(),
                  ),
                ),
                CustomeHeightSpace(height: 30.h),
                CustomeImage(
                  imagePath: "assets/imgs/Logo.png",
                  width: 150.w,
                  height: 150.h,
                ),
                CustomeHeightSpace(height: 30.h),
                Container(
                  padding: EdgeInsets.all(10.w),
                  width: width,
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
                          title: "Enter your name",
                          textEditingController: name,
                          valid: (value) {
                            if (value!.isEmpty) {
                              return "name can not be empty";
                            }
                          },
                          icon: Icons.person,
                          textInputType: TextInputType.visiblePassword,
                        ),
                        CustomeHeightSpace(height: 20.h),
                        CustomeTextFormFiled(
                          title: "Enter your email",
                          textEditingController: email,
                          valid: (value) {
                            if (value!.isEmpty) {
                              return "Email can not be empty";
                            }
                            if(!EmailValidator.validate(email.text)){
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
                        CustomeHeightSpace(height: 20.h),
                        CustomeButton(
                          title: "REGISTER",
                          onpress: () async {
                            if (formState.currentState!.validate()) {
                              try {
                                final credential = await FirebaseAuth.instance
                                    .createUserWithEmailAndPassword(
                                      email: email.text,
                                      password: password.text,
                                    );
                                await showDialog(
                                  context: context,
                                  builder: (context) => CustomeDialog(
                                    imagePath: "assets/imgs/success.json",
                                    title: "Success, you must verfiy your email",
                                    onpress: () {
                                      FirebaseAuth.instance.currentUser!.sendEmailVerification();
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) => Login(),
                                        )
                                      );
                                    },
                                  ),
                                );
                              } on FirebaseAuthException catch (e) {
                                if (e.code == 'weak-password' ||
                                    e.code == 'invalid-password') {
                                  await showDialog(
                                    context: context,
                                    builder: (context) => CustomeDialog(
                                      imagePath: "assets/imgs/Fail.json",
                                      title: "Password can not be less than 6 char",
                                      onpress: () {
                                        Navigator.of(context).pop();
                                      },
                                    ),
                                  );
                                }else if(e.code == 'email-already-in-use'){
                                  await showDialog(
                                    context: context,
                                    builder: (context) => CustomeDialog(
                                      imagePath: "assets/imgs/Fail.json",
                                      title: "Email already in use",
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
                              "alerdy have an account? ",
                              style: TextStyle(color: ColorApp.colorffff),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                    builder: (context) => Login(),
                                  ),
                                  (route) => false,
                                );
                              },
                              child: Text(
                                "Login",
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
