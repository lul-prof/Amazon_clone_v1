import 'package:amazon_clone/constants/global_variables.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class AddProductScreen extends StatefulWidget {
  static const String routeName='/add-products';
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:PreferredSize(
        preferredSize: Size.fromHeight(50.0), 
        child: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: GlobalVariables.appBarGradient
            ),
          ),
          title: Text('Add Product',style: TextStyle(
            fontWeight: FontWeight.bold,
          ),

          ),
          centerTitle: true,

        ),
      ), 
      body: Column(
        children: [
          Container(
            decoration: 
          ),
        ],
      ),
    );
  }
}