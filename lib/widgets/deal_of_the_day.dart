import 'package:amazon_clone/features/home/services/home_services.dart';
import 'package:amazon_clone/models/product_model.dart';
import 'package:amazon_clone/widgets/clicked_product_widget.dart';
import 'package:amazon_clone/widgets/loader_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class DealOfTheDay extends StatefulWidget {
  const DealOfTheDay({super.key});

  @override
  State<DealOfTheDay> createState() => _DealOfTheDayState();
}

class _DealOfTheDayState extends State<DealOfTheDay> {
  Product? product;
  HomeServices homeServices=HomeServices();
  @override
  void initState() {
    super.initState();
    fetchdeal();
  }
  void fetchdeal()async{
    product=await homeServices.fetchDealOfTheDay(context: context);
    setState(() {
      
    });
  }
  @override
  Widget build(BuildContext context) {
    return product==null
    ? LoaderWidget(text: 'Fetching deal of the day...')
    : Column(
      children: [
        Container(
          alignment: Alignment.topLeft,
          padding: EdgeInsets.only(left: 10, top: 15),
          child: Text('Deal of the day', style: TextStyle(fontSize: 20)),
        ),
        /*
        Image.network(
          product!.images[0],
          height: 235,
          fit: BoxFit.fitHeight,
        ),
        */

        //Corousel
        CarouselSlider(
              items: product!.images.map((img) {
                return GestureDetector(
                  onTap:(){
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return ClickedProductWidget(
                        id: product!.id, 
                        name: product!.name, 
                        images: product!.images, 
                        price: product!.price, 
                        description: product!.description,
                        product: product!,
                        );
                    },),);
                  },
                  child: Builder(
                    builder: (BuildContext context) {
                      return Image.network(
                        img,
                        fit: BoxFit.fitHeight,
                        height: 300,
                        width: double.infinity,
                      );
                    },
                  ),
                );
              }).toList(),
              options: CarouselOptions(
                viewportFraction: 1,
                height: 300,
                autoPlay: true,
                autoPlayAnimationDuration: Duration(seconds: 5),
                enableInfiniteScroll: true,
                animateToClosest: true,
                autoPlayCurve: Curves.easeInOut,
              ),
            ),

        Divider(
          color: Colors.black26,
        ),

        SizedBox(height: 10,),

        Container(
          alignment: Alignment.topLeft,
          padding: EdgeInsets.only(left: 15),
          child: Text(product!.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(
            
          )
          ,),
        ),

        Container(
          alignment: Alignment.topLeft,
          padding: EdgeInsets.only(left: 15),
          child: Text('kes ${(product!.price.toString())}', style: TextStyle(
            fontWeight: FontWeight.w800
          )
          ,),
        ),

       SizedBox(height: 10,),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ...product!.images.map((img)=>
                GestureDetector(
                  onTap:(){
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return ClickedProductWidget(
                        id: product!.id, 
                        name: product!.name, 
                        images: product!.images, 
                        price: product!.price, 
                        description: product!.description,
                        product: product!,
                        );
                    },),);
                  },
                  child: Image.network(
                    img,
                    fit: BoxFit.cover,
                    width: 100,
                    height: 100,
                    ),
                ),)
            ],

          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 15).copyWith(left: 15),
          alignment: Alignment.topLeft,
          child: Text('See all deals',
          style: TextStyle(
            color: Colors.cyan[800],
            
          ),
          ),

        ),

      ],
    );
  }
}
