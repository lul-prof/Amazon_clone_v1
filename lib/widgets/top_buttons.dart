import 'package:amazon_clone/widgets/top_button.dart';
import 'package:flutter/material.dart';

class TopButtons extends StatelessWidget {
  const TopButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //first row
        Row(
          children: [
            TopButton(
              text: 'Your Orders', 
              onPressed: () {
                
              },
              ),

              TopButton(
              text: 'Turn Seller', 
              onPressed: () {
                
              },
              ),
          ],
        ),

        SizedBox(height: 10.0,),
        
        //second row
        Row(
          children: [
            TopButton(
              text: 'Logout', 
              onPressed: () {
                
              },
              ),

            TopButton(
              text: 'Your Wishlist', 
              onPressed: () {
                
              },
              ),  

          ],
        ),

      ],
    );
  }
}