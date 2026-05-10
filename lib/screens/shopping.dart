import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce2/color_app.dart';
import 'package:ecommerce2/custome_screen/custome_appbar.dart';
import 'package:ecommerce2/custome_screen/custome_dialog.dart';
import 'package:ecommerce2/custome_screen/custome_loading.dart';
import 'package:ecommerce2/custome_screen/custome_totoal_price.dart';
import 'package:ecommerce2/custome_screen/cutome_title_product.dart';
import 'package:ecommerce2/providers/cartProvider.dart';
import 'package:ecommerce2/screens/checkout.dart';
import 'package:ecommerce2/screens/mainHome.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class Shopping extends StatefulWidget{
  const Shopping({super.key});
  @override
  State<Shopping> createState() => _Shopping();
}
class _Shopping extends State<Shopping>{
  bool loading = true;
  @override
  void initState() {
    showLoading();
    super.initState();
    Future.microtask(() {
      Provider.of<ProviderCart>(context, listen: false).loadChart();
    });
  }
  Future<void> showLoading() async {
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      loading = false;
    });
  }
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorApp.colorffff,
      appBar: CustomeAppbar(title: "Your products"),
      body: (loading)? CustomeLoading() :Consumer<ProviderCart>(builder: (context , value , child){
        if(value.carts.isNotEmpty){
          double result = value.allPrice;
          double finalResult = double.parse(result.toStringAsFixed(3));
        return Stack(
          children: [
            Container(
              margin: EdgeInsets.all(10.w),
              child: ListView.builder(
                itemCount: value.carts.length,
                itemBuilder: (context, index) {
                  double resultTotal = value.carts[index].totalPrice;
                  double finalresultTotal  = double.parse(resultTotal.toStringAsFixed(3));
                  return Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(bottom: 10.h),
                        decoration: BoxDecoration(
                          border: Border.all(color: ColorApp.color0A30 , width: 1.sp),
                          borderRadius: BorderRadius.all(Radius.circular(10.r))
                        ),
                        padding: EdgeInsets.all(15.w),
                        child: Column(
                          children: [
                            CutomeTitleProduct(title: value.carts[index].title),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(onPressed: () async {
                                  await showDialog(context: context, builder: (context) => CustomeDialog(imagePath: "assets/imgs/delete.json", title: "Are you sure?" , onpress: () async {
                                    await value.deleteProduct(value.carts[index].id);
                                    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => MainHome()), (route) => false);
                                  },));
                                }, icon: Icon(Icons.delete , color: ColorApp.color0A30,)),
                                CachedNetworkImage(imageUrl: value.carts[index].thumbnail , width: 150.w,height: 150.w,),
                                Column(
                                  children: [
                                  Text("price = ${value.carts[index].price}\$"),
                                  IconButton(onPressed: (){
                                    value.addOneproduct(value.carts[index]);
                                  }, icon: Icon(Icons.add)),
                                  Text("${value.carts[index].number}"),
                                  IconButton(onPressed: (){
                                    value.minusOneproduct(value.carts[index]);
                                  }, icon: Icon(Icons.remove)),
                                  ],
                                )
                              ],
                            ),
                            CustomeTotoalPrice(price: "Totla price = ${finalresultTotal}\$"),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Positioned(
              width: width,
              bottom: 0,
              child: 
                  Container(
                    padding: EdgeInsets.all(10.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MaterialButton(
                          color: ColorApp.color0A30,
                          onPressed: (){
                            Navigator.of(context).push(MaterialPageRoute(builder: (context) => Checkout()));
                        } , child: Text("Check out" , style: TextStyle(color: ColorApp.colorffff),),),
                        Container(padding: EdgeInsets.all(10.w), color: ColorApp.color0A30 , child: Text("Total price = ${finalResult}" , style: TextStyle(color: ColorApp.colorffff),),)
                      ],
                    ),
                  ))
          ],
        );
        }else{
          return Center(child: Lottie.asset("assets/imgs/no_item.json", width: 200.w, height: 200.h),);
        }
      }),
    );
  }
}