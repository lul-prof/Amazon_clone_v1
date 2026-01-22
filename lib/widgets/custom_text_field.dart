import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool isPass;
  final int maxlines;
  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.isPass=false,
    this.maxlines=1
    });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxlines,
      obscureText: isPass ? true : false,
      controller:controller ,
      decoration: InputDecoration(
        hintText: hintText,
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.black38
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.black38
          ),
        ),
      ),
      validator: (value) {
        if(value==null || value.isEmpty){
          return 'Enter your $hintText';
        }
        return null;
        
      },
    );
  }
}