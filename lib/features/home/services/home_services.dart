import 'dart:convert';

import 'package:amazon_clone/constants/error_handling.dart';
import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/constants/utils.dart';
import 'package:amazon_clone/models/product_model.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

class HomeServices {
  Future<List<Product>> fetchCategoryProducts({required BuildContext context, required String category,})
  async{
      final userProvider=Provider.of<UserProvider>(context,listen: false);
      List<Product> productList=[];
    try{
        
        http.Response response=await http.get(
          Uri.parse('$uri/api/products?category=$category'),
          headers: <String,String> {
                'Content-Type':'application/json; charset=UTF-8',
                'auth-token':userProvider.user.token,

          },
        );
        httpErrorHandle(
          response: response, 
          context: context, 
          onSuccess:() {
          for(int i=0;i<jsonDecode(response.body).length;i++){
            productList.add(
            Product.fromJson(jsonEncode(jsonDecode(response.body)[i]))
      );
      }
      },
      );

    }catch(e){
      showSnackBar(context, e.toString());
    }
    return productList;
  }

  //Deal of the day
  Future<Product> fetchDealOfTheDay({
    required BuildContext context, 
    })
      async{
          final userProvider=Provider.of<UserProvider>(context,listen: false);
          Product product=Product(
            name: '', 
            description: '', 
            price: 0, 
            quantity: 0, 
            category: '', 
            images: []
            );
        try{
            http.Response response=await http.get(
              Uri.parse('$uri/api/deal-of-day'),
              headers: <String,String> {
                    'Content-Type':'application/json; charset=UTF-8',
                    'auth-token':userProvider.user.token,
              },
            );
            httpErrorHandle(
              response: response, 
              context: context, 
              onSuccess:() {
                product=Product.fromJson(response.body);
              },
            );

        }catch(e){
          showSnackBar(context, e.toString());
        }
        return product;
      }
  
}