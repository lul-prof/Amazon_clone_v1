import 'package:amazon_clone/constants/global_variables.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class CarouselImages extends StatelessWidget {
  const CarouselImages({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      items: GlobalVariables.carouselImages.map((img){
        return Builder(builder: (BuildContext context) {
          return Image.network(img,
          fit: BoxFit.cover,
          height: 200,
          );
          
        },);
      }).toList(),
      options: CarouselOptions(
        viewportFraction: 1,
        height: 200,
        autoPlay: true,
        autoPlayAnimationDuration: Duration(seconds: 1),
        enableInfiniteScroll: true,
        animateToClosest: true,
        autoPlayCurve: Curves.easeIn
      ),
      );
  }
}