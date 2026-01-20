import 'dart:convert';
import 'package:amazon_clone/constants/error_handling.dart';
import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/constants/utils.dart';
import 'package:amazon_clone/widgets/bottom_bar.dart';
import 'package:amazon_clone/features/home/screens/home_screen.dart';
import 'package:amazon_clone/models/user_model.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService{

  //Sign Up user

  void signUpUser({
    required BuildContext context,
    required String email,
    required String password,
    required String name,
  })async{
    try {
      User user=User(
        id: '', 
        name: name, 
        email: email,
        password: password, 
        address: '', 
        type: '', 
        token: ''
        );

        http.Response response = await http.post(
          Uri.parse("$uri/api/signup"),
          body: user.toJson(),
        
          headers: <String,String> {
            'Content-Type':'application/json; charset=UTF-8'
          }
          );
          httpErrorHandle(
            response: response, 
            context: context, 
            onSuccess: () {
              showSnackBar(context, 'Account Created! Login with the same credentials');
            },
            );
          print(response.body);
          print(response.statusCode);

    } catch (e) {
      showSnackBar(context, e.toString());
      // 
    }
  }



  void signInUser({
    required BuildContext context,
    required String email,
    required String password,
  })async{
    try {
     
        http.Response response = await http.post(
          Uri.parse("$uri/api/login"),
          body: jsonEncode({
            'email':email,
            'password':password,
          }),
          headers: <String,String> {
            'Content-Type':'application/json; charset=UTF-8'
          }
          );
          httpErrorHandle(
            response: response, 
            context: context, 
            onSuccess: () async{
              SharedPreferences prefs=await SharedPreferences.getInstance();
              context.read<UserProvider>().setUser(response.body);
              await prefs.setString('auth-token', jsonDecode(response.body)['token']);
              //Navigator.pushNamedAndRemoveUntil(context, BottomBar.routeName, (route) => false);
              showSnackBar(context, 'Login Successful!');

            },
            );
          print(response.body);
          print(response.statusCode);

    } catch (e) {
      showSnackBar(context, e.toString());
      // 
    }
  }


void getUserData({
    BuildContext? context,
   
  })async{
    try {

      SharedPreferences prefs= await SharedPreferences.getInstance();

      String? token=prefs.getString('auth-token');

      if(token==null){
        prefs.setString('auth-token','');
      }

       var tokenResponse = await http.post(
          Uri.parse("$uri/api/tokenValidation"),
          
          headers: <String,String> {
            'Content-Type':'application/json; charset=UTF-8',
            'auth-token':token!
          }
          );
        var response= jsonDecode(tokenResponse.body); 

        if(response['valid']==true){
          http.Response userRes=await http.get(
          Uri.parse("$uri/api/getUserData"),
          headers: <String,String> {
            'Content-Type':'application/json; charset=UTF-8',
            'auth-token':token
          }
          );

          context!.read<UserProvider>().setUser(userRes.body);

        } 

    } catch (e) {
      showSnackBar(context!, e.toString());
      // 
    }
  }


}