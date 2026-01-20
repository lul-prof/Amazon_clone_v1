import 'package:amazon_clone/constants/error_handling.dart';
import 'package:amazon_clone/widgets/single_product.dart';
import 'package:flutter/material.dart';


class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> {
  List list=[
    'assets/images/electronics.jpeg',
    'assets/images/mobiles.jpeg',
    'assets/images/appliances.jpeg',
    'assets/images/fashion.jpeg'
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(10.0),
          //Row
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Your Orders',
              style: TextStyle(
                fontSize: 22.0,
                fontWeight: FontWeight.bold
              ),
              ),
              GestureDetector(
                onTap: () {
                 showAboutDialog(context: context);
                },
                child: Text(
                  'see all',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                    fontSize: 16.0
                  ),
                  ),
              ),
              //!Display products
              
            ],
          ),
        ),
        Container(
          height: 170,
          padding:EdgeInsets.only(left: 20,top: 20,right: 0),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: list.length,
            itemBuilder: (context, index) {
              return SingleProduct(img: list[index]);
          },),

                
        ),
      ],
    );
  }
}