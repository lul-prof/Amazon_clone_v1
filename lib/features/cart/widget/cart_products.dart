import 'package:amazon_clone/features/cart/services/cart_services.dart';
import 'package:amazon_clone/features/rating/services/product_services.dart';
import 'package:amazon_clone/models/product_model.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartProducts extends StatefulWidget {
  final int index;
  const CartProducts({
    super.key,
    required this.index
    });

  @override
  State<CartProducts> createState() => _CartProductsState();
}

class _CartProductsState extends State<CartProducts> {
  final ProductServices productServices=ProductServices();
  final CartServices cartServices=CartServices();

  void increaseQuantity(Product product){
    productServices.addToCart(context: context, product: product);
  
  }

  void decreseQuantity(Product product){
    cartServices.removeFromCart(context: context, product: product);
  }

  @override
  Widget build(BuildContext context) {
    final productCart=context.watch<UserProvider>().user.cart[widget.index];
    final product=Product.fromMap(productCart['product']);
    final quantity=productCart['quantity'];
    return Column(
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 10),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap:()=> increaseQuantity(product),
              child: Row(
                children: [
                  Image.network(
                    product.images[0],
                    fit: BoxFit.fitHeight,
                    height: 135,
                    width: 135,
                  ),
                  Column(
                    children: [
                      Container(
                        width: 235,
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          product.name,
                          style: TextStyle(fontSize: 16),
                          maxLines: 2,
                          overflow: TextOverflow.visible,
                        ),
                      ),

                      Container(
                        width: 235,
                        padding: EdgeInsets.only(left: 10, top: 5),
                        child: Text(
                          'kes ${(product.price).toString()}',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.visible,
                        ),
                      ),

                      Container(
                        width: 235,
                        padding: EdgeInsets.only(left: 10),
                        child: Text('Eligible for free shipping'),
                      ),

                      Container(
                        width: 235,
                        padding: EdgeInsets.only(left: 10),
                        child: Text(
                          product.quantity <= 100
                              ? 'Remaining ${product.quantity}'
                              : 'In Stock',
                          maxLines: 2,
                          style: product.quantity <= 100
                              ? TextStyle(color: Colors.red)
                              : TextStyle(color: Colors.teal),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.black12,
                    width: 1.5
                  ),
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.black12
                ),
                child: Row(
                  children: [
                    InkWell(
                      onTap:(){
                        decreseQuantity(product);
                      },
                      child: Container(
                        width: 35,
                        height: 32,
                        alignment: Alignment.center,
                        child: Icon(Icons.remove,size: 18,),
                      ),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black12,width: 1.5),
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(0)
                      ),
                      child: Container(
                        width: 35,
                        height: 32,
                        alignment: Alignment.center,
                        child:Text(quantity.toString()) ,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        increaseQuantity(product);
                      },
                      child: Container(
                        width: 35,
                        height: 32,
                        alignment: Alignment.center,
                        child: Icon(Icons.add,size: 18,),
                      ),
                    ),
                  ],
                ),
              ),  

            ],
          ),
        ),
      ],
    );
  }
}