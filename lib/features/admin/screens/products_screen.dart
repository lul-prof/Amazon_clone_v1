import 'package:amazon_clone/constants/global_variables.dart';
import 'package:flutter/material.dart';


class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(child: Text('Products'),),
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        backgroundColor: Colors.cyan[600],
        tooltip: 'Add a product',
        splashColor: Colors.cyan,
        onPressed: (){
          Navigator.pushNamed(context, '/add-products');
        },
        child: Icon(Icons.add,
        color: Colors.black,
        fontWeight: FontWeight.w500,
        ),
        
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
    );
  }
}