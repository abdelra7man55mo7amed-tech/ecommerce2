import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce2/color_app.dart';
import 'package:ecommerce2/custome_screen/custome_appbar.dart';
import 'package:ecommerce2/custome_screen/custome_dialog.dart';
import 'package:ecommerce2/custome_screen/custome_loading.dart';
import 'package:ecommerce2/custome_screen/cutome_title_product.dart';
import 'package:ecommerce2/providers/cartProvider.dart';
import 'package:ecommerce2/screens/mainHome.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class Favorites extends StatefulWidget{
  @override
  State<Favorites> createState() => _Favorites();
}
class _Favorites extends  State<Favorites>{
  bool loading = true;
  Future<void> showLoading() async {
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      loading = false;
    });
  }
  void initState() {
    showLoading();
    super.initState();
    Future.microtask(() {
      Provider.of<ProviderCart>(context, listen: false).loadFavs();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorApp.colorffff,
      appBar: CustomeAppbar(title: "Favourites"),
      body: (loading)? CustomeLoading() :Consumer<ProviderCart>(builder: (context , value , child){
        if(value.favs.isEmpty){
          return Center(child: Lottie.asset("assets/imgs/no_item.json" , width: 200.w , height: 200.h),);
        }else{
          return Container(
          margin: EdgeInsets.all(10),
          child: ListView.builder(
            itemCount: value.favs.length,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.only(bottom: 10.h),
                decoration: BoxDecoration(
                  border: Border.all(color: ColorApp.color0A30),
                  borderRadius: BorderRadius.all(Radius.circular(10.r))
                ),
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    CutomeTitleProduct(title: value.favs[index].title),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                                IconButton(onPressed: () async {
                                  await showDialog(context: context, builder: (context) => CustomeDialog(imagePath: "assets/imgs/delete.json", title: "Are you sure?" , onpress: () async {
                                    await value.toggleFav(value.favs[index]);
                                    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => MainHome()), (route) => false);
                                  },));
                        }, icon: Icon(Icons.delete , color: ColorApp.color0A30)),
                        CachedNetworkImage(imageUrl: value.favs[index].thumbnail , width: 150.w,height: 150.w,),
                        Row(
                          children: [
                            Text("${value.favs[index].rating}" , style: TextStyle(color: ColorApp.color0A30),),
                            Icon(Icons.star , color: Colors.amber,)
                          ],
                        )
                      ],
                    )
                  ],
                ),
              );
            },
          ),
        );
        }
      }),
    );
  }
}