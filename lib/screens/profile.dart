import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce2/color_app.dart';
import 'package:ecommerce2/custome_screen/custome_Height_space.dart';
import 'package:ecommerce2/custome_screen/custome_appbar.dart';
import 'package:ecommerce2/custome_screen/custome_loading.dart';
import 'package:ecommerce2/providers/cartProvider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class Profile extends StatefulWidget {
  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  bool loading = true;
  String uid = FirebaseAuth.instance.currentUser!.uid;
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        loading = false;
      });
    });
    Future.microtask(() {
      Provider.of<ProviderCart>(context, listen: false).loadChart();
    });
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );
    if (pickedFile == null) return;
    File file = File(pickedFile.path);
    List<int> bytes = await file.readAsBytes();
    String base64Image = base64Encode(bytes);
    await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .set({
      "image": base64Image,
    }, SetOptions(merge: true));

    setState(() {});
  }
  Widget buildAvatar(String base64Image) {
    return CircleAvatar(
      radius: 50,
      backgroundImage: MemoryImage(base64Decode(base64Image)),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorApp.colorffff,
      appBar: CustomeAppbar(title: "Your profile"),
      body: loading
          ? CustomeLoading()
          : Container(
              margin: EdgeInsets.all(20.w),
              child: ListView(
                children: [
                  Center(
                    child: GestureDetector(
                      onTap: pickImage,
                      child: StreamBuilder(
                        stream: FirebaseFirestore.instance
                            .collection("users")
                            .doc(uid)
                            .snapshots(),
                        builder: (context, snapshot) {
                          if (!snapshot.hasData ||
                              !snapshot.data!.exists) {
                            return const CircleAvatar(
                              radius: 50,
                              child: Icon(Icons.person),
                            );
                          }
                          var data = snapshot.data!.data()
                              as Map<String, dynamic>;
                          String base64Image = data["image"] ?? "";
                          if (base64Image.isEmpty) {
                            return const CircleAvatar(
                              radius: 50,
                              child: Icon(Icons.person),
                            );
                          }
                          return buildAvatar(base64Image);
                        },
                      ),
                    ),
                  ),
                  CustomeHeightSpace(height: 10.h),
                  showImagemessage(),
                  CustomeHeightSpace(height: 5.h),
                  Divider(color: ColorApp.color0A30,),
                  CustomeHeightSpace(height: 10.h),
                  showSectiontitle("Account"),
                  CustomeHeightSpace(height: 10.h),
                  showData("Email", FirebaseAuth.instance.currentUser?.email),
                  CustomeHeightSpace(height: 5.h),
                  Divider(color: ColorApp.color0A30,),
                  CustomeHeightSpace(height: 10.h),
                  showSectiontitle("your favourites"),
                  CustomeHeightSpace(height: 10.h),
                  Consumer<ProviderCart>(builder: (context , value , child){
                    if(value.favs.isEmpty){
                      return Text("No items" , style: TextStyle(color: ColorApp.color0A30),textAlign: TextAlign.center,);
                    }else{
                      return Container(
                        height: 100.h,
                        child: ListView.builder(
                          itemCount: value.favs.length,
                          itemBuilder: (context, index) {
                            return Text(value.favs[index].title , style: TextStyle(color: ColorApp.color0A30),textAlign: TextAlign.center,);
                          },
                        ),
                      );
                    }
                  }),
                  CustomeHeightSpace(height: 5.h),
                  Divider(color: ColorApp.color0A30,),
                  CustomeHeightSpace(height: 10.h),
                  showSectiontitle("Your products"),
                  CustomeHeightSpace(height: 10.h),
                  Consumer<ProviderCart>(builder: (context , value , child){
                    if(value.carts.isEmpty){
                      return Text("No items" , style: TextStyle(color: ColorApp.color0A30),textAlign: TextAlign.center,);
                    }else{
                      return Container(
                        height: 100.h,
                        child: ListView.builder(
                          itemCount: value.carts.length,
                          itemBuilder: (context, index) {
                            return Text(value.carts[index].title , style: TextStyle(color: ColorApp.color0A30),textAlign: TextAlign.center,);
                          },
                        ),
                      );
                    }
                  }),
                  CustomeHeightSpace(height: 5.h),
                  Divider(color: ColorApp.color0A30,),
                ],
              ),
            ),
    );
  }
  Widget showImagemessage()  {
    return Center(child: Text("Clik on image to change it" , style: TextStyle(color: ColorApp.color0A30),),);
  }
  Widget showSectiontitle(String title){
    return Text(title , style: TextStyle(color: ColorApp.color0A30),textAlign: TextAlign.center,);
  }
  Widget showData(String data , value){
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(data , style: TextStyle(color: ColorApp.color0A30),),
          Text(value ,style: TextStyle(color: ColorApp.color0A30) )
        ],
      ),
    );
  }
}