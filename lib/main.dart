import 'package:ecommerce2/Apis/Requst_category.dart';
import 'package:ecommerce2/Apis/Reust_search_product.dart';
import 'package:ecommerce2/Cuibts/category_cuibt_cubit.dart';
import 'package:ecommerce2/Cuibts/product_cuibt_cubit.dart';
import 'package:ecommerce2/Cuibts/search_cuibt.dart';
import 'package:ecommerce2/providers/cartProvider.dart';
import 'package:ecommerce2/repos/repos_catgeory.dart';
import 'package:ecommerce2/repos/repos_serach.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'package:ecommerce2/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
final FlutterLocalNotificationsPlugin plugin =
    FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Stripe.publishableKey = StripKey.publischKey;
  const AndroidInitializationSettings androidSettings =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings settings =
      InitializationSettings(android: androidSettings);

  await plugin.initialize(settings);
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // await LocalNotificationService.init();
  // await PushNotifications.init();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CategoryCuibtCubit(
          ReposCatgeory(requstCategory: RequstCategory()))),

        BlocProvider(create: (context) => ProductCuibtCubit(
          ReposCatgeory(requstCategory: RequstCategory()))),

        BlocProvider(create: (context) => SearchCuibt(
          ReposSerach(ReustSearchProduct()))),

        ChangeNotifierProvider.value(value: ProviderCart()),
      ],
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(363, 825),
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(fontFamily: "Lato"),
          home: FutureBuilder(future: goHome(), builder: (contex , snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return Scaffold(body: Center(child: Lottie.asset("assets/imgs/Loading.json"),));
            }else if(snapshot.hasData){
              return snapshot.data!;
            }
            return Container();
          })
        );
      },
    );
  }
}