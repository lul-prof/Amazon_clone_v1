import 'package:flutter/material.dart';

class LoaderWidget extends StatelessWidget {
  final String text;
  const LoaderWidget({super.key,required this.text});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator.adaptive(

          ),

          SizedBox(height: 15.0,),

          Text(text,style: TextStyle(
            fontSize: 16.0,
            color: Colors.grey[700],
            fontWeight: FontWeight.bold
          ),),

        ],
      ),
    );
  }
}