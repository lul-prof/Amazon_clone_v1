import 'dart:io';

import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/constants/utils.dart';
import 'package:amazon_clone/features/admin/services/admin_services.dart';
import 'package:amazon_clone/widgets/custom_button.dart';
import 'package:amazon_clone/widgets/custom_text_field.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';



class AddProductScreen extends StatefulWidget {
  static const String routeName='/add-products';
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final TextEditingController _nameController =TextEditingController();
  final TextEditingController _descriptionController =TextEditingController();
  final TextEditingController _priceController =TextEditingController();
  final TextEditingController _quantityController =TextEditingController();

  final AdminServices adminServices=AdminServices();

  final _productFormKey=GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
  }

  String category='Mobiles';

  

  List<File> images=[];
  

  List<String> productCategories=[
    'Mobiles',
    'Essentials',
    'Appliances',
    'Books',
    'Fashion'
  ];

  void sellProduct()async{
    if(_productFormKey.currentState!.validate() && images.isNotEmpty){
      adminServices.sellProduct(
        context: context, 
        name: _nameController.text, 
        description: _descriptionController.text, 
        price: double.parse(_priceController.text), 
        quantity:  double.parse(_quantityController.text), 
        category: category, 
        images: images
        );
    }
    showSnackBar(context, 'Provide the images');
  }

  void selectImages()async{
    var res=await pickImages();
    setState(() {
      images=res;
    });

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:PreferredSize(
        preferredSize: Size.fromHeight(50.0), 
        child: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: GlobalVariables.appBarGradient
            ),
          ),
          title: Text('Add Product',style: TextStyle(
            fontWeight: FontWeight.bold,
          ),

          ),
          centerTitle: true,

        ),
      ), 
      body: SingleChildScrollView(
        child: Form(
          key: _productFormKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
            children: [
              /*
              SizedBox(height: 20.0,),
              images.isNotEmpty
               ? Container(
                height: 150,
                 child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: images.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Stack(
                          children: [
                             ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child:  kIsWeb
                                    ? Image.network(
                                        images[index].path,
                                        width: 150,
                                        height: 150,
                                        fit: BoxFit.cover,
                                      )
                                    : Image.file(
                                        images[index],
                                        width: 150,
                                        height: 150,
                                        fit: BoxFit.cover,
                                      ),
                                ),
                          ],
                        ),
                        );
                    
                  },),
               )
                : SizedBox(),
              */  
              images.isNotEmpty
               ? kIsWeb ?
                 Center(child: Text('Images Preview not supported for Web'),)
                :  
                CarouselSlider(
                    items:images.map((img){
                      return Builder(builder: (BuildContext context) {
                        return Image.file(img,
                        fit: BoxFit.cover,
                        height: 200,
                        );
                        
                      },);
                    }).toList(),
                    options: CarouselOptions(
                      viewportFraction: 1,
                      height: 200,
                      autoPlay: true,
                      autoPlayAnimationDuration: Duration(seconds: 1),
                      enableInfiniteScroll: true,
                      animateToClosest: true,
                      autoPlayCurve: Curves.easeIn
                    ),
                    )
                 :
                 SizedBox(), 
              SizedBox(height: 10.0,),
              GestureDetector(
                onTap: selectImages,
                child: DottedBorder(
                  options: RectDottedBorderOptions(
                    dashPattern: [10,5],
                    strokeWidth: 1,
                    strokeCap: StrokeCap.round,                  
                  ),
                  child: Container(
                  width: double.infinity,
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0)
                  ),
                            
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.folder_open,size: 40,),
                      SizedBox(height: 15,),
                      Text('Select Product Images',style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey[400]
                      ),)
                    ],
                  ),
                ),
                ),
              ),

              SizedBox(height: 20,),

              CustomTextField(
                controller: _nameController, 
                hintText: 'Product Name'
              ),

              SizedBox(height: 10,),

              CustomTextField(
                controller: _descriptionController, 
                hintText: 'Description',
                maxlines: 5,
              ),

              SizedBox(height: 10,),

              CustomTextField(
                controller: _priceController, 
                hintText: 'Price'
              ),

              SizedBox(height: 10,),

              CustomTextField(
                controller: _quantityController, 
                hintText: 'Quantity'
              ),

              SizedBox(height: 10,),


              SizedBox(
                width: double.infinity,
                child: DropdownButton(
                  value: category,
                  icon: Icon(Icons.keyboard_arrow_down),
                  onChanged: (String? newValue) {
                    setState(() {
                      category=newValue!;
                    }); 
                  },
                  items: productCategories.map((String item){
                    return DropdownMenuItem(
                      value: item,
                      child: Text(item),
                    );
                  }).toList(),
 
 
                  ),

              ),

              SizedBox(height: 10,), 

              CustomButton(
                text: 'Sell', 
                onTap: sellProduct,
                ),             
            ],
          ),
          ),
        ),
      ),
    );
  }
}