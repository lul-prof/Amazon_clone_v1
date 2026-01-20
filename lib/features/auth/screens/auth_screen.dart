import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/auth/services/auth_service.dart';
import 'package:amazon_clone/widgets/custom_button.dart';
import 'package:amazon_clone/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';


enum Auth{
  signIn,
  signUp,
}

class AuthScreen extends StatefulWidget {
  static const String routeName='/auth-screen';
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  Auth _auth=Auth.signUp;
  final _signUpFormKey=GlobalKey<FormState>();
  final _signInFormKey=GlobalKey<FormState>();

  final TextEditingController _emailController=TextEditingController();
  final TextEditingController _passwordController=TextEditingController();
  final TextEditingController _nameController=TextEditingController();
  final AuthService authService=AuthService();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void signUpUser(){
    authService.signUpUser(
      context: context, 
      email: _emailController.text, 
      password: _passwordController.text, 
      name: _nameController.text
      );
  }

  void signInUser(){
    authService.signInUser(
      context: context, 
      email: _emailController.text, 
      password: _passwordController.text, 
      );
  }

  @override  
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GlobalVariables.greyBackgroundCOlor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500
                ),
                ),
                
                ListTile(
                  tileColor: _auth==Auth.signUp 
                  ? GlobalVariables.backgroundColor
                  : GlobalVariables.greyBackgroundCOlor
                  ,
                  title: Text('Create Account',style:TextStyle(
                    fontWeight: FontWeight.bold
                  ),
                  ),

                  leading: Radio(
                    
                    activeColor: GlobalVariables.secondaryColor,
                    value: Auth.signUp,
                    groupValue: _auth,
                    onChanged: (Auth? val){
                      setState(() {
                        _auth=val!;
                      });
                    },
                    ),
                ),


                if(_auth==Auth.signUp)
                  Container(
                    padding: EdgeInsets.all(8.0),
                    color: GlobalVariables.backgroundColor,
                    child: Form(
                      key: _signUpFormKey,
                      child: Column(
                        children: [
                          CustomTextField(
                            controller: _nameController,
                            hintText: 'Name',
                            ),
                          
                          SizedBox(height: 10.0,),
                    
                          CustomTextField(
                            controller: _emailController,
                            hintText: 'Email',
                            ),
                    
                          SizedBox(height: 10.0,),
                    
                          CustomTextField(
                            controller: _passwordController,
                            hintText: 'Password',
                            isPass: true,
                            ),
                            
                          SizedBox(height: 10.0,),  

                          CustomButton(
                            text: 'Sign Up', 
                            onTap: () {
                              if(_signUpFormKey.currentState!.validate()){
                                signUpUser();
                              }
                            },
                          ),
                        ],
                      ),
                      ),
                  ),
                


                 ListTile(
                  tileColor: _auth==Auth.signIn
                  ? GlobalVariables.backgroundColor
                  : GlobalVariables.greyBackgroundCOlor,
                  title: Text('Sign In',style:TextStyle(
                    fontWeight: FontWeight.bold
                  ),
                  ),

                  leading: Radio(
                    activeColor: GlobalVariables.secondaryColor,
                    value: Auth.signIn,
                    groupValue: _auth,
                    onChanged: (Auth? val){
                      setState(() {
                        _auth=val!;
                      });
                    },
                    ),
                ),

                 if(_auth==Auth.signIn)
                  Container(
                    padding: EdgeInsets.all(8.0),
                    color: GlobalVariables.backgroundColor,
                    child: Form(
                      key: _signInFormKey,
                      child: Column(
                        children: [
                          CustomTextField(
                            controller: _emailController,
                            hintText: 'Email',
                            ),
                    
                          SizedBox(height: 10.0,),
                    
                          CustomTextField(
                            controller: _passwordController,
                            hintText: 'Password',
                            isPass: true,
                            ),
                            
                          SizedBox(height: 10.0,),  

                          CustomButton(
                            text: 'Sign In', 
                            onTap: () {
                              if(_signInFormKey.currentState!.validate()){
                                signInUser();
                              }
                            },
                          ),
                        ],
                      ),
                      ),
                  ),
                
            ],
          ),
        )
        ),
    );
  }
}