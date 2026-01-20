import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/admin/screens/products_screen.dart';
import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;

class AdminScreen extends StatefulWidget {
  static const String routeName='/admin-home';
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  int _page=0;
  double width=42;
  double borderWidth=4.5;


  List<Widget> pages=[
    ProductsScreen(),
    Center(child: Text('analytics'),),
    Center(child: Text('Cart'),),

  ];

  void updatePage(int page){
    setState(() {
      _page=page;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.0), 
        child: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: GlobalVariables.appBarGradient
            ),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                alignment: Alignment.topLeft,
                child: Image.asset('assets/images/amazon_in.png',
                width: 120,
                height: 45,
                color: Colors.black,
                ) ,
              ),

              Text(
                'Admin',
                style: TextStyle(fontWeight: FontWeight.bold),
                )
              
            ],
          ),
        ),
      ),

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
            child: Icon(Icons.post_add),
          ),
          label: 'products',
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
            child: Icon(Icons.analytics),
          ),
          label: 'analytics',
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
            child: Icon(Icons.shopping_bag),
          ),
          label: 'orders',
          ),
        ],
        ),
    );
  }
}