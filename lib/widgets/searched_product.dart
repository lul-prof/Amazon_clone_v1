import 'package:amazon_clone/models/product_model.dart';
import 'package:amazon_clone/widgets/clicked_product_widget.dart';
import 'package:amazon_clone/widgets/stars_widget.dart';
import 'package:flutter/material.dart';

class SearchedProduct extends StatelessWidget {
  final Product product;
  const SearchedProduct({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
   
    double totalRating = 0;
    for (int i = 0; i < product.rating!.length; i++) {
      totalRating += product.rating![i].rating;
    }
    double avgRating = 0;
    if (totalRating != 0) {
      avgRating = totalRating / product.rating!.length;
    }
    return Column(
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 10),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return ClickedProductWidget(
                        id: product.id,
                        name: product.name,
                        images: product.images,
                        price: product.price,
                        description: product.description,
                        product: product,
                      );
                    },
                  ),
                );
              },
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
                        child: StarsWidget(rating: avgRating),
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
      ],
    );
  }
}
