import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/address/screens/address_screen.dart';
import 'package:amazon_clone/features/cart/widget/cart_products.dart';
import 'package:amazon_clone/features/cart/widget/cart_subtotal.dart';
import 'package:amazon_clone/features/search/screens/search_screen.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:amazon_clone/widgets/address_box.dart';
import 'package:amazon_clone/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  TextEditingController searchController=TextEditingController();


  void navigateToSearchScreen(String query){
    Navigator.pushNamed(
      context, SearchScreen.routeName,
      arguments: query
      );
  }
  @override
  Widget build(BuildContext context) {
    final user=context.watch<UserProvider>().user;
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
                      controller: searchController,
                      onFieldSubmitted: navigateToSearchScreen,
                      decoration: InputDecoration(
                        prefixIcon: InkWell(
                          onTap: (){},
                          child: Padding(
                            padding: EdgeInsetsGeometry.only(left: 6),
                            child: IconButton(
                              onPressed: () => navigateToSearchScreen(searchController.text),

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
    
    body: SingleChildScrollView(
      child: Column(
        children: [
          AddressBox(),
          CartSubtotal(),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: CustomButton(
              text: 'Proceed to Buy (${user.cart.length})', 
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return AddressScreen();
                },),);
              },
              textColor: Colors.black,
              ),
          ),
          SizedBox(height: 15,),
          Container(
            color: Colors.black12.withOpacity(0.08),
            height: 1,
          ),
          SizedBox(height: 5,),
          ListView.builder(
            shrinkWrap: true,
            itemCount: user.cart.length,
            physics: AlwaysScrollableScrollPhysics(),
            scrollDirection: Axis.vertical,
            itemBuilder: (context, index) {
              return CartProducts(index: index);
            
          },),

        ],
      ),
    ),
    );
  }
}