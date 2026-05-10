import 'package:ecommerce2/color_app.dart';
import 'package:ecommerce2/screens/Home.dart';
import 'package:ecommerce2/screens/profile.dart';
import 'package:ecommerce2/screens/shopping.dart';
import 'package:ecommerce2/screens/fav.dart';
import 'package:flutter/material.dart';

class MainHome extends StatefulWidget{
  const MainHome({super.key});
  @override
  State<MainHome> createState() => _MainHome();
}
class _MainHome extends State<MainHome>{
  int currentIndex = 0;
    List<Widget> screens = [
      Home(),
      Shopping(),
      Favorites(),
      Profile()
    ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorApp.colorffff,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: "shopping"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "favorites"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "profile"
          ),
        ],
      ),
      body: screens[currentIndex],
    );
  }
}