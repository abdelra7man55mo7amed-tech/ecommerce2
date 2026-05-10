import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce2/color_app.dart';
import 'package:ecommerce2/custome_screen/custome_Height_space.dart';
import 'package:ecommerce2/custome_screen/custome_appbar.dart';
import 'package:ecommerce2/custome_screen/custome_button.dart';
import 'package:ecommerce2/custome_screen/custome_dialog.dart';
import 'package:ecommerce2/model/model_category_product.dart';
import 'package:ecommerce2/providers/cartProvider.dart';
import 'package:ecommerce2/screens/shopping.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class Productdetails extends StatelessWidget{
  final ModelCategoryProduct modelCategoryProduct;
  const Productdetails(this.modelCategoryProduct);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorApp.colorffff,
      appBar: CustomeAppbar(title: modelCategoryProduct.title),
      body: ListView(
        children: [
          CustomeHeightSpace(height: 10.h),
          buildProductimage(),
          CustomeHeightSpace(height: 20.h),
          buildProductTitle(),
          Container(
            padding: EdgeInsets.all(20),
            child: buildProductDescrption(),
          ),
          Container(
            padding: EdgeInsets.all(20),
            child: buidPriceandrating(),
          ),
          Consumer<ProviderCart>(builder: (context , value , child){
            return Container(
            padding: EdgeInsets.only(left: 10.w ,  bottom: 10.h , right: 10.w),
            child: CustomeButton(title: "BUY NOW",onpress: () async {
              await showDialog(context: context, builder: (context) => CustomeDialog(imagePath: "assets/imgs/cart.json", title: "Are you sure" , onpress: () async {
                await value.appProduct(modelCategoryProduct);
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => Shopping()));
              },));
            },),
            );
          })
        ],
      ),
    );
  }
  Widget buildProductimage(){
    return CachedNetworkImage(imageUrl: modelCategoryProduct.productImage);
  }
  Widget buildProductTitle(){
    return Text(modelCategoryProduct.title , style: TextStyle(color: ColorApp.color0A30 , fontSize: 22.sp),textAlign: TextAlign.center,);
  }
  Widget buildProductDescrption(){
    return Text(modelCategoryProduct.description , style: TextStyle(color: ColorApp.color0A30 , fontSize: 20.sp),textAlign: TextAlign.center,);
  }
  Widget buidPriceandrating(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        buildPrice(),
        buildRating()
      ],
    );
  }
  Widget buildPrice(){
    return Text("price = ${modelCategoryProduct.price}\$");
  }
  Widget buildRating(){
    return Row(
      children: [
        Text("${modelCategoryProduct.rating}"),
        Icon(Icons.star , color: Colors.amber,)
      ],
    );
  }
}