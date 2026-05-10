import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce2/Cuibts/category_cuibt_cubit.dart';
import 'package:ecommerce2/Cuibts/product_cuibt_cubit.dart';
import 'package:ecommerce2/Cuibts/search_cuibt.dart';
import 'package:ecommerce2/color_app.dart';
import 'package:ecommerce2/custome_screen/custome_Height_space.dart';
import 'package:ecommerce2/custome_screen/custome_appbar.dart';
import 'package:ecommerce2/custome_screen/custome_dialog.dart';
import 'package:ecommerce2/custome_screen/custome_drawer.dart';
import 'package:ecommerce2/custome_screen/custome_image.dart';
import 'package:ecommerce2/custome_screen/custome_indactor.dart';
import 'package:ecommerce2/custome_screen/custome_loading.dart';
import 'package:ecommerce2/providers/cartProvider.dart';
import 'package:ecommerce2/screens/custome_help.dart';
import 'package:ecommerce2/screens/fav.dart';
import 'package:ecommerce2/screens/mainHome.dart';
import 'package:ecommerce2/screens/onboarding_screen.dart';
import 'package:ecommerce2/screens/productDetails.dart';
import 'package:ecommerce2/screens/profile.dart';
import 'package:ecommerce2/screens/shopping.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _Home(); 
}
class _Home extends State<Home>{
  int currentIndex = 0;
  String categoryName = "";
  PageController pageController = PageController();
  bool isSearching = false;
  @override
  void initState() {
    context.read<CategoryCuibtCubit>().showCategory();
    context.read<ProductCuibtCubit>().getProduct("beauty");
    super.initState();
      Future.microtask(() {
    context.read<ProviderCart>().loadFavs();
  });
  }
  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorApp.colorffff,
      drawer: Drawer(
        backgroundColor: ColorApp.color0A30,
        child: Container(
          margin: EdgeInsets.all(20.w),
          child: Column(
            children: [
              CustomeHeightSpace(height: 20.h),
              CircleAvatar(
                radius: 60,
                backgroundColor: Colors.white,
                child: ClipOval(
                  child: Image.asset(
                    "assets/imgs/Logo.png",
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
              ),
              ),
              ),
              CustomeHeightSpace(height: 20.h),
              CustomeDrawer(title: "profile", icon:Icons.person, onpress: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => Profile()));
              }),
              Divider(color: ColorApp.colorffff,),
              CustomeDrawer(title: "shopping", icon:Icons.shopping_bag, onpress: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => Shopping()));
              }),
              Divider(color: ColorApp.colorffff,),
              CustomeDrawer(title: "favoutite", icon:Icons.favorite, onpress: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => Favorites()));
              }),
              Divider(color: ColorApp.colorffff,),
              CustomeDrawer(title: "help", icon:Icons.help, onpress: (){
                Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => CustomeHelp()) , (route) => false);
              }),
              Divider(color: ColorApp.colorffff,),
              CustomeDrawer(title: "Home", icon:Icons.home, onpress: (){
                Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => MainHome()) , (route) => false);
              }),
              Divider(color: ColorApp.colorffff,),
            ],
          ),
        ),
      ),
      appBar: CustomeAppbar(
        title: "Home",
        logOuticon: Icons.exit_to_app,
        logOut: ()  async{
          await showDialog(context: context, builder: (context) => CustomeDialog(imagePath: "assets/imgs/Logout.json", title: "Are you sure" , onpress: () async {
          final prefs = await SharedPreferences.getInstance();
          prefs.setBool("seenOnbord", false);
          await FirebaseAuth.instance.signOut();
          Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => OnboardingScreen()), (routr) => false);
          },));
        },
      ),
      body: ListView(
        children: [
          buildHomeimgaes(),
          CustomeHeightSpace(height: 20.h),
          buildIndactor(),
          CustomeHeightSpace(height: 40.h),
          isSearching? Container() :Container(
            padding: EdgeInsets.all(10.w),
            child: buildCategory(),
          ),
          CustomeHeightSpace(height: 30.h),
          isSearching? buildSearch() : buildProduct(),
          CustomeHeightSpace(height: 20.h),
        ],
      ),
    );
  }

  Widget buildHomeimgaes() {
    return Container(
      child: Stack(
        children: [
          buildPageviewimgaes(),
          Container(
            margin: EdgeInsets.all(10.w),
            child: TextFormField(
              onChanged: (value) {
              if (value.isNotEmpty) {
                setState(() {
                  isSearching = true;
              });
              context.read<SearchCuibt>().searchProduct(value);
            } else {
              setState(() {
            isSearching = false;
          });
          }},
              decoration: InputDecoration(
                contentPadding: EdgeInsets.all(10),
                hint: Text("Search" , style: TextStyle(color: ColorApp.colorffff),),
                suffixIcon: Icon(Icons.search , color: ColorApp.colorffff,),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: ColorApp.colorffff , width: 2.sp),
                  borderRadius: BorderRadius.all(Radius.circular(15.r))
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: ColorApp.colorffff , width: 2.sp),
                  borderRadius: BorderRadius.all(Radius.circular(20.r))
                )
              ),
            ),
          ),
          buildOfferinfo("Material superior", "From 20 Abril to 25"),
        ],
      ),
    );
  }

  Widget buildPageviewimgaes() {
    return Container(
      height: 400.h,
      child: PageView(
        controller: pageController,
        onPageChanged: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        children: [
          buildImage("assets/imgs/img1.png"),
          buildImage("assets/imgs/img2.png"),
          buildImage("assets/imgs/img3.png"),
        ],
      ),
    );
  }

  Widget buildImage(String imagePath) {
    return CustomeImage(imagePath: imagePath, width: 400, height: 400 , fitImage: BoxFit.fill,);
  }

  Widget buildOfferinfo(String produtName, String description) {
    return Container(
      height: 400.h,
      padding: EdgeInsets.all(20.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "${produtName}",
            style: TextStyle(color: ColorApp.colorffff, fontSize: 25.sp),
          ),
          CustomeHeightSpace(height: 10.h),
          Text(
            "50%",
            style: TextStyle(color: ColorApp.colorffff, fontSize: 25.sp),
          ),
          CustomeHeightSpace(height: 10.h),
          Text(
            description,
            style: TextStyle(color: ColorApp.colorffff, fontSize: 25.sp),
          ),
        ],
      ),
    );
  }

  Widget buildIndactor() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomeDot(active: currentIndex == 0),
        SizedBox(width: 5.w),
        CustomeDot(active: currentIndex == 1),
        SizedBox(width: 5.w),
        CustomeDot(active: currentIndex == 2)
      ],
    );
  }
  Widget buildCategory(){
    return Container(
      child: buildBlocBuildercategory(),
    );
  }
  Widget buildBlocBuildercategory(){
    return BlocBuilder<CategoryCuibtCubit ,  CategoryCuibtState>(builder: (context , state){
      if(state is Loading){
        return CustomeLoading();
      }
      if(state is Success){
        return Container(
          height: 50.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: state.allCategory.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  setState(() {
                    categoryName = state.allCategory[index];
                  });
                  context.read<ProductCuibtCubit>().getProduct(state.allCategory[index]);
                },
                child: Container(
                  padding: EdgeInsets.all(10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border.all(width: 2.sp , color: ColorApp.color0A30),
                    borderRadius: BorderRadius.all(Radius.circular(50.r)),
                    color: (categoryName == state.allCategory[index])? ColorApp.color0A30 : ColorApp.colorffff 
                  ),
                  margin: EdgeInsets.only(right: 10.w),
                  child: Text(state.allCategory[index] , style: TextStyle(color: (categoryName == state.allCategory[index])? ColorApp.colorffff: ColorApp.color0A30),),
                ),
              );
            },
          ),
        );
      }
      if(state is Error){
        return Center(child: Lottie.asset("assets/imgs/Error404.json" , width: 200.w , height: 200.h),);
      }
      return Container();
    });
  }
  Widget buildProduct(){
    return BlocBuilder<ProductCuibtCubit, CategoryCuibtState>(
      builder: (context, state) {
        if(state is Loading){
          return CustomeLoading();
        }
        if(state is SuccessProduct){
          return Container(
            height: 375.h,
            padding: EdgeInsets.all(10.w),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: state.allproduct.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => Productdetails(state.allproduct[index])));
                  },
                  child: Container(
                    height: 375.h,
                    width: 300.w,
                    margin: EdgeInsets.only(right: 15.w),
                    padding: EdgeInsets.all(20.w),
                    decoration: BoxDecoration(
                      border: Border.all(width: 1 , color: ColorApp.color0A30)
                    ),
                    child: Column(
                      children: [
                        CachedNetworkImage(
                          imageUrl: state.allproduct[index].thumbnail,
                          width: 150.w,
                          height: 150.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Text(state.allproduct[index].title , style: TextStyle(color: ColorApp.color0A30),),
                            ),
                            Text("${state.allproduct[index].price}\$" , style: TextStyle(color: ColorApp.color0A30),)
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(onPressed: (){
                              Provider.of<ProviderCart>(context , listen: false).toggleFav(state.allproduct[index]);
                            }, icon: Icon(
                              context.watch<ProviderCart>().favs.any(
                                                  (e) =>
                                                      e.id ==
                                                      state
                                                          .allproduct[index]
                                                          .id,
                                                )
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            color: Colors.red,
                                          ),),
                            Row(
                              children: [
                                Text("${state.allproduct[index].rating}" , style: TextStyle(color: ColorApp.color0A30),),
                                Icon(Icons.star , color: Colors.amber,)
                              ],
                            )
                          ],
                        ),
                        Consumer<ProviderCart>(builder: (context , value , child){
                          return TextButton(onPressed: () async {
                            await showDialog(context: context, builder: (context) => CustomeDialog(imagePath: "assets/imgs/cart.json", title: "Are you sure" , onpress: () async  {
                              await value.appProduct(state.allproduct[index]);
                              Navigator.of(context).push(MaterialPageRoute(builder: (context) => Shopping()));
                            },));
                        }, child: Text("Buy now" , style: TextStyle(color: ColorApp.color0A30),));
                        })
                      ],
                    )
                  ),
                );
              },
            ),
          );
        }
        if(state is Error){
          return Center(child: Text(state.message , style: TextStyle(color: ColorApp.color0A30),),);
        }
        return Container();
      },
    );
  }
  Widget buildSearch(){
    return BlocBuilder<SearchCuibt, CategoryCuibtState>(
      builder: (context, state) {
        if(state is Loading){
          return CustomeLoading();
        }
        if(state is SuccessProduct){
          return Container(
            margin: EdgeInsets.all(10),
            height: 400.h,
            child: ListView.builder(
              itemCount: state.allproduct.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => Productdetails(state.allproduct[index])));
                  },
                  child: Container(
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.only(bottom: 10.h),
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorApp.color0A30 , width: 2.sp),
                      borderRadius: BorderRadius.all(Radius.circular(15.r)),
                    ),
                    child: Column(
                      children: [
                        Text(state.allproduct[index].title , style: TextStyle(color: ColorApp.color0A30),textAlign: TextAlign.center,),
                        CustomeHeightSpace(height: 10.h),
                        Center(child: CachedNetworkImage(imageUrl: state.allproduct[index].thumbnail , width: 200.w,height: 200.w,fit: BoxFit.cover,),),
                        CustomeHeightSpace(height: 10.h),
                        Text("${state.allproduct[index].price}\$" , style: TextStyle(color: ColorApp.color0A30),textAlign: TextAlign.center,)
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        }
        if(state is SearchEmpty){
          return Center(child: Text("No items found" , style: TextStyle(color: ColorApp.color0A30),),);
        }
        return Container();
      },
    );
  }
}