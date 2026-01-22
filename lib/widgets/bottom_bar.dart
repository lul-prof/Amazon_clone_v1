import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/account/screens/account_screen.dart';
import 'package:amazon_clone/features/cart/screens/cart_screen.dart';
import 'package:amazon_clone/features/home/screens/home_screen.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:provider/provider.dart';

class BottomBar extends StatefulWidget {
  static const String routeName='/actual-home';
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int _page=0;
  double width=42;
  double borderWidth=4.5;


  List<Widget> pages=[
    HomeScreen(),
    AccountScreen(),
    CartScreen(),

  ];

  void updatePage(int page){
    setState(() {
      _page=page;
    });
  }


  @override
  Widget build(BuildContext context) {
    final userCartLen=Provider.of<UserProvider>(context,listen: false).user.cart.length;
    return Scaffold(
      body: pages[_page],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _page,
        selectedItemColor: GlobalVariables.selectedNavBarColor,
        unselectedItemColor: GlobalVariables.unselectedNavBarColor,
        backgroundColor: GlobalVariables.backgroundColor,
        iconSize: 28,
        onTap:updatePage ,
        items: [
          BottomNavigationBarItem(icon: Container(
            width: width,
            decoration: BoxDecoration(
              border: Border(top:BorderSide(
                color: _page==0 ? GlobalVariables.selectedNavBarColor : GlobalVariables.backgroundColor,
              width: borderWidth,
              ))
            ),
            child: Icon(Icons.home),
          ),
          label: 'home',
          ),

          //Item 2 Account
          BottomNavigationBarItem(icon: Container(
            width: width,
            decoration: BoxDecoration(
              border: Border(top:BorderSide(
                color: _page==1 ? GlobalVariables.selectedNavBarColor : GlobalVariables.backgroundColor,
              width: borderWidth,
              ))
            ),
            child: Icon(Icons.person),
          ),
          label: 'account',
          ),

          //Item 3 Cart
          BottomNavigationBarItem(icon: Container(
            width: width,
            decoration: BoxDecoration(
              border: Border(top:BorderSide(
                color: _page==2 ? GlobalVariables.selectedNavBarColor : GlobalVariables.backgroundColor,
              width: borderWidth,
              ))
            ),
            child: badges.Badge(
              badgeContent: Text(userCartLen.toString()),
              badgeAnimation: badges.BadgeAnimation.rotation(
                animationDuration: Duration(seconds: 1),
                colorChangeAnimationDuration: Duration(seconds: 1),
                loopAnimation: false,
                curve: Curves.fastOutSlowIn,
                colorChangeAnimationCurve: Curves.easeInCubic,
              ),
              badgeStyle: badges.BadgeStyle(
                badgeColor: Colors.white,
              ),
              child: Icon(
                Icons.shopping_cart_outlined
                )),
          ),
          label: 'cart',
          ),
        ],
        ),
    );
  }
}