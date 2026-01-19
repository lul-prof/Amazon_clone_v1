import 'package:amazon_clone/constants/global_variables.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
    });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
       style: ElevatedButton.styleFrom(
        backgroundColor: GlobalVariables.secondaryColor,
        minimumSize: Size(double.infinity, 50.0),
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(2)
        ),
        foregroundColor: Colors.white
       ),
      child: Text(text),
       );
  }
}