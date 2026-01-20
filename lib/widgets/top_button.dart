import 'package:amazon_clone/constants/global_variables.dart';
import 'package:flutter/material.dart';


class TopButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const TopButton({
    super.key,
    required this.text,
    required this.onPressed
    });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        height: 40,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.white,
            width: 0.0,
          ),
          borderRadius: BorderRadius.circular(50.0),
          color: Colors.white
        ),
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            backgroundColor: GlobalVariables.greyBackgroundCOlor,
            elevation: 4.0
          ),
          child: Text(text,
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.normal
          ),),
          ),
      ),
    );
  }
}