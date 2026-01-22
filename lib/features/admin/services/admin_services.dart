import 'dart:convert';
import 'dart:io';

import 'package:amazon_clone/constants/error_handling.dart';
import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/constants/utils.dart';
import 'package:amazon_clone/models/product_model.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';


class AdminServices {
  void sellProduct({
    required BuildContext context,
    required String name,
    required String description,
    required double price,
    required double quantity,
    required String category,
    required List<File> images,
  }) async {
    try{
      final cloudinary=CloudinaryPublic('dmhj79wij', "hellofromprof");

      List<String> imageUrls=[];

      for(int i=0; i<images.length;i++){
        CloudinaryResponse response= await cloudinary.uploadFile(
          CloudinaryFile.fromFile(images[i].path,folder: name),
          );
          imageUrls.add(response.secureUrl);
      }

      Product product=Product(
        name: name, 
        description: description, 
        price: price, 
        quantity: quantity, 
        category: category, 
        images: imageUrls
        );

       final userProvider = Provider.of<UserProvider>(context, listen: false); 

       http.Response response=await http.post(Uri.parse('$uri/admin/add-product'),
       headers:<String,String> {
        'Content-Type':'application/json; charset=UTF-8',
        'auth-token':userProvider.user.token,
       },
       body: jsonEncode(product.toJson())
       );
       httpErrorHandle(
        response: response, 
        context: context, 
        onSuccess: () {
            showSnackBar(context, 'Product added successfully');
            Navigator.pop(context);
       },
       );

    }catch (e){
      showSnackBar(context, e.toString());
    }
  }



  //Get all products

  Future<List<Product>> getProducts(BuildContext context)async{
    final userProvider=Provider.of<UserProvider>(context,listen: false);
    List<Product> productList=[];
    try{
      http.Response response=await http.get(Uri.parse('$uri/admin/get-products'),
      headers: <String,String> {
            'Content-Type':'application/json; charset=UTF-8',
            'auth-token':userProvider.user.token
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

  //delete product
  void deleteProduct({
    required BuildContext context,
    required Product product, 
    required VoidCallback onSuccess
    })async{
      try{
        final userProvider=Provider.of<UserProvider>(context,listen: false);
        http.Response response=await http.post(
          Uri.parse('$uri/admin/delete-product'),
          headers: <String,String> {
                'Content-Type':'application/json; charset=UTF-8',
                'auth-token':userProvider.user.token,

          },
          body:jsonEncode({'id':product.id}),
        );

        httpErrorHandle(
          response: response, 
          context: context, 
          onSuccess:() {
            onSuccess();
        },
      );

    }catch(e){
      showSnackBar(context, e.toString());
    }

    }

}