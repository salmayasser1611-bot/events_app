import 'package:events_app/Home/tabs/favorite_tab/favorite_tab.dart';
import 'package:events_app/Home/tabs/home_tab/home_tab.dart';
import 'package:events_app/Home/tabs/profile_tab/profile_tab.dart';
import 'package:events_app/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../generated/l10n.dart';
import '../utils/app_colors.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    List<Widget>tabs=[
      HomeTab(),
      FavoriteTab(),
      ProfileScreen()
    ];
    int selectedIndex=0;
    return Scaffold(
      bottomNavigationBar:  BottomNavigationBar(
        currentIndex: selectedIndex,
          onTap:(index) {
          selectedIndex=index;
          setState(() {
          });
          },
          items: [
            BottomNavigationBarItem(
       label: S.of(context).home,
       icon: Icon(Icons.home_filled,
         color: AppColors.greyColor,)),
            BottomNavigationBarItem(
                label: S.of(context).favorite,
                icon: Icon(Icons.favorite,
                  color: AppColors.greyColor,)),
            BottomNavigationBarItem(
                label: S.of(context).profile,
                icon: Icon(Icons.person,
                  color: AppColors.greyColor,
                )),
          ]),
      body: tabs[selectedIndex],
      floatingActionButton:
      FloatingActionButton(
          onPressed: (){
            Navigator.pushReplacementNamed(context, AppRoutes.addEventScreen);
          },
        child: Icon(Icons.add,
          size: 30,
          color: Colors.white,
        ),
      ),

    );
  }}


