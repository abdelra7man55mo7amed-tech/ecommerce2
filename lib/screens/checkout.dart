import 'package:ecommerce2/color_app.dart';
import 'package:ecommerce2/custome_screen/custome_Height_space.dart';
import 'package:ecommerce2/custome_screen/custome_appbar.dart';
import 'package:ecommerce2/custome_screen/custome_dialog.dart';
import 'package:ecommerce2/custome_screen/custome_loading.dart';
import 'package:ecommerce2/custome_screen/custome_text_form_filed.dart';
import 'package:ecommerce2/custome_screen/cutome_title_address.dart';
import 'package:ecommerce2/providers/cartProvider.dart';
import 'package:ecommerce2/screens/mainHome.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class Checkout extends StatefulWidget{
  @override
  State<Checkout> createState() => _Checkout();
}
class _Checkout extends State<Checkout>{
  TextEditingController address = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  bool loading = true;
  @override
  void initState() {
    showLoading();
    super.initState();
  }
  @override
  void dispose() {
    address.dispose();
    name.dispose();
    phone.dispose();
    super.dispose();
  }
  Future<void> showLoading() async {
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      loading = false;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomeAppbar(title: "Chek out"),
      backgroundColor: ColorApp.colorffff,
      body: (loading)? CustomeLoading() :Container(
        margin: EdgeInsets.all(20.w),
        child: Form(
          key: formstate,
          child: ListView(
            children: [
              CutomeTitleAddress(title: "Address",),
              CustomeHeightSpace(height: 5.h),
              CustomeTextFormFiled(title: "Enter your address", textEditingController: address, valid: (val){
                if(val!.isEmpty){
                  return "Address can not be empty";
                }
              }, icon: Icons.email, 
              textInputType: TextInputType.emailAddress , borderColor: ColorApp.color0A30,),
              CustomeHeightSpace(height: 10.h),
              CutomeTitleAddress(title: "Name",),
              CustomeHeightSpace(height: 5.h),
              CustomeTextFormFiled(title: "Enter your name", textEditingController: name, valid: (val){
                if(val!.isEmpty){
                  return "Name can not be empty";
                }
              }, icon: Icons.person, 
              textInputType: TextInputType.name , borderColor: ColorApp.color0A30),
              CustomeHeightSpace(height: 10.h),
              CutomeTitleAddress(title: "phone",),
              CustomeHeightSpace(height: 5.h),
              CustomeTextFormFiled(title: "Enter your Phone", textEditingController: phone, valid: (val){
                if(val!.isEmpty){
                  return "Phone can not be empty";
                }
              }, icon: Icons.phone, 
              textInputType: TextInputType.phone , borderColor: ColorApp.color0A30),
              CustomeHeightSpace(height: 30,),
              Text("your products" , style: TextStyle(color: ColorApp.color0A30 , fontSize: 22.sp),textAlign: TextAlign.center,),
              CustomeHeightSpace(height: 10.h),
              Consumer<ProviderCart>(builder: (context , value , child){
                return Container(
                  height: 200.h,
                  child: ListView.builder(
                    itemCount:value.carts.length ,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: EdgeInsets.all(10.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(child: Text("${value.carts[index].title} ${[value.carts[index].number]}" , style: TextStyle(color: ColorApp.color0A30),),),
                            Text("${value.carts[index].totalPrice.toStringAsFixed(3)}\$" , style: TextStyle(color: ColorApp.color0A30),)
                          ],
                        ),
                      );
                    },
                  ),
                );
              }),
              CustomeHeightSpace(height: 100.h),
              Consumer<ProviderCart>(builder: (context , value , child){
                return Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MaterialButton(
                        color: ColorApp.color0A30,
                        onPressed: () async {
                          if(formstate.currentState!.validate())  {
                            // String result = await PaymentStrip.makePayment(value.allPrice, "USD");
                            // if(result == "success")  {
                            //   await showDialog(context: context, builder: (context) => CustomeDialog(imagePath: "assets/imgs/success.json", title: "Success" , onpress: () {
                            //     Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => MainHome()), (route) => false);
                            //   },));
                            //   paymentNotfactions();
                            // }
                            // else{
                            //   await showDialog(context: context, builder: (context) => CustomeDialog(imagePath: "assets/imgs/Fail.json", title: "Failed" , onpress: () {
                            //     Navigator.of(context).pop();
                            //   },));
                            // }
                          }
                      } , child: Text("Check out" , style: TextStyle(color: ColorApp.colorffff),),),
                      Text("${value.allPrice.toStringAsFixed(3)}\$" , style: TextStyle(color: ColorApp.color0A30),)
                    ],
                  ),
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}