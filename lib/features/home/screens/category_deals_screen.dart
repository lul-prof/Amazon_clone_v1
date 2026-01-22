import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/home/services/home_services.dart';
import 'package:amazon_clone/models/product_model.dart';
import 'package:amazon_clone/widgets/clicked_product_widget.dart';
import 'package:amazon_clone/widgets/loader_widget.dart';
import 'package:flutter/material.dart';

class CategoryDealsScreen extends StatefulWidget {
  final String category;
  static const String routeName='/category-deals';
  const CategoryDealsScreen({super.key,required this.category});

  @override
  State<CategoryDealsScreen> createState() => _CategoryDealsScreenState();
}

class _CategoryDealsScreenState extends State<CategoryDealsScreen> {

  HomeServices homeServices=HomeServices();
  List<Product>? products=[];

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  void fetchProducts()async{
    products=await homeServices.fetchCategoryProducts(
      context: context, 
      category: widget.category
      );
    setState(() {
      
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
                widget.category,
                style: TextStyle(fontWeight: FontWeight.bold),
                )
              
            ],
          ),
        ),
      ),

      body: products==null 
      ? LoaderWidget(text: 'Fetching ${widget.category}') 
      : Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
            alignment: Alignment.topLeft,
            child:Text('Keep shopping for ${widget.category}',
            style: TextStyle(
              fontSize: 20
            ),
            ),
          ),

          SizedBox(
            height: 170,
            child: GridView.builder(
              padding: EdgeInsets.only(left: 15),
              scrollDirection: Axis.vertical,
              itemCount: products!.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.6,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,                
                ), 
                itemBuilder: (context, index) {
                  final product=products![index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(context,MaterialPageRoute(builder: (context) {
                        return ClickedProductWidget(
                          id: product.id, 
                          name: product.name, 
                          images: product.images, 
                          price: product.price, 
                          description: product.description,
                          product: product,
                          );
                      },),);
                    },
                    child: Column(
                      children: [
                        SizedBox(
                          height: 130,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black12,width: 0.5)
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Image.network(product.images[0],
                              fit: BoxFit.cover,
                              ),
                              ),
                            ),
                        ),
                        Container(
                          alignment: Alignment.topLeft,
                          padding: EdgeInsets.only(left: 0,top: 5,right: 15),
                          child: Text(product.name,maxLines: 1,overflow: TextOverflow.ellipsis,) ,
                        ),
                      ],
                    ),
                  );
                },
                ),
          ),
        ],
      ),
    );
  }
}