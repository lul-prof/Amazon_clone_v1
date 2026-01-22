import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/rating/services/product_services.dart';
import 'package:amazon_clone/features/search/screens/search_screen.dart';
import 'package:amazon_clone/models/product_model.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:amazon_clone/widgets/custom_button.dart';
import 'package:amazon_clone/widgets/stars_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';

class ClickedProductWidget extends StatefulWidget {
  final String? id;
  final String name;
  final List<String> images;
  final double price;
  final String description;
  final Product? product;
  const ClickedProductWidget({
    super.key,
    required this.id,
    required this.name,
    required this.images,
    required this.price,
    required this.description,
    this.product
  });

  @override
  State<ClickedProductWidget> createState() => _ClickedProductWidgetState();
}

class _ClickedProductWidgetState extends State<ClickedProductWidget> {

  ProductServices productServices=ProductServices();

  double avgRating=0;
  double myRating=0;


  @override
  void initState() {
    super.initState();   
    double totalRating=0;
    for(int i=0;i<widget.product!.rating!.length;i++){
      totalRating+=widget.product!.rating![i].rating;
      if(widget.product!.rating![i].userId==Provider.of<UserProvider>(context,listen: false).user.id){
        myRating=widget.product!.rating![i].rating;
    }
  }

  if(totalRating!=0){
    avgRating=totalRating/widget.product!.rating!.length;
  }
    
  }


  @override
  Widget build(BuildContext context) {
    final user=context.watch<UserProvider>().user;
    
    final TextEditingController searchController = TextEditingController(
      text: widget.name,
    );

    void navigateToSearchScreen(String query) {
      Navigator.pushNamed(context, SearchScreen.routeName, arguments: query);
    }

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(65.0),
        child: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(gradient: GlobalVariables.appBarGradient),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  height: 42,
                  margin: EdgeInsets.only(left: 15),
                  child: Material(
                    borderRadius: BorderRadius.circular(7),
                    elevation: 1,
                    child: TextFormField(
                      controller: searchController,
                      onFieldSubmitted: navigateToSearchScreen,
                      decoration: InputDecoration(
                        prefixIcon: InkWell(
                          onTap: () {},
                          child: Padding(
                            padding: EdgeInsetsGeometry.only(left: 6),
                            child: IconButton(
                              onPressed: () =>
                                  navigateToSearchScreen(searchController.text),

                              icon: Icon(
                                Icons.search,
                                color: Colors.black,
                                size: 23,
                              ),
                            ),
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.only(top: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(7.0)),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(7.0)),
                          borderSide: BorderSide(
                            color: Colors.black38,
                            width: 1,
                          ),
                        ),
                        hintText: 'Search Amazon.in',
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 17,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 5.0),
              IconButton(onPressed: () {}, icon: Icon(Icons.mic)),
            ],
          ),
        ),
      ),

      body: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        scrollDirection: Axis.vertical,

        child: Column(
          children: [
            //First child
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text(widget.id ?? widget.name), StarsWidget(rating: avgRating,)],
              ),
            ),

            SizedBox(height: 15),

            //Corousel -second child
            CarouselSlider(
              items: widget.images.map((img) {
                return Builder(
                  builder: (BuildContext context) {
                    return Image.network(
                      img,
                      fit: BoxFit.fitHeight,
                      height: 300,
                      width: double.infinity,
                    );
                  },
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

            Divider(color: Colors.black26),

            /*
          //Second child
          Container(
            alignment: Alignment.topLeft,
            padding: EdgeInsets.only(left: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name),
                SizedBox(height: 10,),
                Center(
                  child: Image.network(images[0],
                  fit: BoxFit.fitHeight,
                  height: 400,
                  width: double.infinity,
                  ),
                ),
              ],
            ),
          ),
      */
            SizedBox(height: 15),

            //Third child,
            Container(
              padding: EdgeInsets.only(left: 10),
              child: Row(
                children: [
                  Text(
                    "Deal Price: ",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    'kes${widget.price.toString()}',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),
            //last child
            Container(
              alignment: Alignment.bottomLeft,
              padding: EdgeInsets.only(left: 10),
              child: Text(widget.description),
            ),

            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.all(10.0),
              child: CustomButton(
                color: Colors.orange.shade800,
                text: 'Buy now',
                onTap: () {
                 
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10.0),
              child: CustomButton(
                textColor: Colors.black,
                text: 'Add to cart',
                onTap: () {
                  productServices.addToCart(
                    context: context, 
                    product: widget.product!
                    );
                },
              ),
            ),

            SizedBox(height: 10),

            Divider(color: Colors.black26),

            Container(
              alignment: Alignment.bottomLeft,
              padding: EdgeInsets.only(left: 10),
              child: Column(
                children: [
                  Text(
                    'Rate The Product',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                ],
              ),
            ),

            /*

            Container(
              padding: EdgeInsets.only(left: 10),
              alignment: Alignment.bottomLeft, 
              child: StarsWidget(
                size: 30,
              )
              ),
            */

            Container(
              padding: EdgeInsets.only(left: 8),
              alignment: Alignment.bottomLeft,
              child: RatingBar.builder(
                glow: true,
                initialRating: myRating,
                maxRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemPadding: EdgeInsetsGeometry.symmetric(horizontal: 4),
                glowColor: Colors.amber,
                itemBuilder:(context, _) => Icon(Icons.star,color: GlobalVariables.secondaryColor,) , 
                onRatingUpdate: (rating) {
                  productServices.rateProduct(
                    context: context, 
                    product: widget.product!, 
                    rating: rating
                  );
                },
                ),
            ),  
          ],
        ),
      ),
    );
  }
}
