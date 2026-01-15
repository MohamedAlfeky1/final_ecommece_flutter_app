import 'package:final_project/home_nav/cart/view.dart';
import 'package:final_project/home_nav/profile/view.dart';
import 'package:final_project/home_nav/search/view.dart';
import 'package:flutter/material.dart';

import '../core/resources/app_colors.dart';
import 'home/view.dart';

class MyBottomNavigationBar extends StatefulWidget {
  const MyBottomNavigationBar({super.key});

  @override
  State<MyBottomNavigationBar> createState() => MyBottomNavigationBarState();
}

class MyBottomNavigationBarState extends State<MyBottomNavigationBar> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    HomeScreen(),
    SearchScreen(),
    CartScreen(),
    // Orders(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: screens.isNotEmpty
          ? screens[selectedIndex]
          : const SizedBox(),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          // borderRadius: BorderRadius.circular(25),
          // border: Border(
          //   top: BorderSide(color: AppColor.greyColor, width: 1.0),
          // ),
          // boxShadow: BoxShadow(
          //   color: Colors.grey.withOpacity(0.5),
          //   spreadRadius: 2,
          //   blurRadius: 5,
          //   offset: Offset(0, 3),
          // )
        ),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: AppColor.primary,
          unselectedItemColor: Colors.grey,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home, size: 30,), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: 'Cart',
            ),
            // BottomNavigationBarItem(
            //   icon: Icon(Icons.receipt_long),
            //   label: 'Orders',
            // ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
