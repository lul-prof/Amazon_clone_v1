import 'package:amazon_clone/constants/global_variables.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';


class StarsWidget extends StatefulWidget {
  final double size;
  final double rating;
  const StarsWidget({
    super.key,
    this.size=15,
    required this.rating
    });

  @override
  State<StarsWidget> createState() => _StarsWidgetState();
}

class _StarsWidgetState extends State<StarsWidget> {
  @override
  Widget build(BuildContext context) {
    return RatingBarIndicator(
      direction: Axis.horizontal,
      itemCount: 5,
      rating: widget.rating,
      itemSize: widget.size,
      itemBuilder: (context, index) {
        return Icon(Icons.star,color: GlobalVariables.secondaryColor,);
      },
      );
  }
}