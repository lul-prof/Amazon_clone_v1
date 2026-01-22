import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/search/services/search_services.dart';
import 'package:amazon_clone/models/product_model.dart';
import 'package:amazon_clone/widgets/address_box.dart';
import 'package:amazon_clone/widgets/loader_widget.dart';
import 'package:amazon_clone/widgets/searched_product.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  static const String routeName='/search-product';
  final String searchQuery;
  const SearchScreen({super.key,required this.searchQuery});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  TextEditingController get _searchController => TextEditingController(text: widget.searchQuery);

  SearchServices searchServices =SearchServices();

  List<Product>? products=[];

  @override
  void initState() {
    super.initState();
    fetchSearchedProduct();
  }

  void fetchSearchedProduct()async{
    products= await searchServices.fetchSearchedProducts(
      context: context, 
      searchQuery: widget.searchQuery
      );
      setState(() {
        
      });
  }

  void navigateToSearchScreen(String query){
    Navigator.pushNamed(
      context, SearchScreen.routeName,
      arguments: query
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(

        preferredSize: Size.fromHeight(65.0), 
        child: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: GlobalVariables.appBarGradient
            ),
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
                      controller: _searchController,
                      onFieldSubmitted: navigateToSearchScreen,
                      decoration: InputDecoration(
                        prefixIcon: InkWell(
                          onTap: (){},
                          child: Padding(
                            padding: EdgeInsetsGeometry.only(left: 6),
                            child: IconButton(
                              onPressed: () => navigateToSearchScreen(_searchController.text),

                              icon: Icon( Icons.search,
                            color: Colors.black,
                            size: 23,
                            ),),
                            ),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.only(top: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(7.0),
                            ),
                            borderSide: BorderSide.none
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(7.0),
                            ),
                            borderSide: BorderSide(color: Colors.black38,width: 1)
                        ),
                        hintText: 'Search Amazon.in',
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 17,
                        )
                      ),
                    ),
                  ),

              ),
              
              ),
              SizedBox(width: 5.0,),
              IconButton(onPressed: (){}, icon: Icon(Icons.mic))
            ],
          ),
        ),
      ),
      body: products==null
      ? LoaderWidget(text: 'Fetching searched products...')
      :Column(
        children: [
          AddressBox(),
          SizedBox(height: 10,),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: products!.length,
              itemBuilder: (context, index) {
                final product=products![index];
                return SearchedProduct(product: product);
              },
              ),
            )
        ],
      ),
    );
  }
}