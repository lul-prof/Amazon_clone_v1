import 'package:flutter/material.dart';

class DealOfTheDay extends StatefulWidget {
  const DealOfTheDay({super.key});

  @override
  State<DealOfTheDay> createState() => _DealOfTheDayState();
}

class _DealOfTheDayState extends State<DealOfTheDay> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          alignment: Alignment.topLeft,
          padding: EdgeInsets.only(left: 10, top: 15),
          child: Text('Deal of the day', style: TextStyle(fontSize: 20)),
        ),

        Image.network(
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSc1o_PEbxnkUN4agoTDw9meOICO7hUAQDNVg&s",
          height: 235,
          fit: BoxFit.fitHeight,
        ),

        Container(
          alignment: Alignment.topLeft,
          padding: EdgeInsets.only(left: 15),
          child: Text('kes 320.0', style: TextStyle(
            fontWeight: FontWeight.w800
          )
          ,),
        ),

        Container(
          alignment: Alignment.topLeft,
          padding: EdgeInsets.only(left: 15, top: 5, right: 40),
          child: Text('Amazon', maxLines: 2, overflow: TextOverflow.ellipsis),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSTX2iH4QlqiDuE7ALpCWt77po-Agp3Rft6tA&s",fit: BoxFit.fitWidth,width: 100,height: 100,),
              SizedBox(width: 2.0,),
              Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4CfwkI3nwykhhmP9KFX_qzi5fxknLNzHtoA&s',fit: BoxFit.fitWidth,width: 100,height: 100,),
              SizedBox(width: 2.0,),
              Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4CfwkI3nwykhhmP9KFX_qzi5fxknLNzHtoA&s',fit: BoxFit.fitWidth,width: 100,height: 100,),
              SizedBox(width: 2.0,),
              Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSTX2iH4QlqiDuE7ALpCWt77po-Agp3Rft6tA&s",fit: BoxFit.fitWidth,width: 100,height: 100,),
              SizedBox(width: 2.0,),
              Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4CfwkI3nwykhhmP9KFX_qzi5fxknLNzHtoA&s',fit: BoxFit.fitWidth,width: 100,height: 100,),
              SizedBox(width: 2.0,),
              Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4CfwkI3nwykhhmP9KFX_qzi5fxknLNzHtoA&s',fit: BoxFit.fitWidth,width: 100,height: 100,),
            ],

          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 15).copyWith(left: 15),
          alignment: Alignment.topLeft,
          child: Text('See all deals',
          style: TextStyle(
            color: Colors.cyan[800],
            
          ),
          ),

        ),

      ],
    );
  }
}
