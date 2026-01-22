import 'package:amazon_clone/constants/utils.dart';
import 'package:amazon_clone/features/admin/services/admin_services.dart';
import 'package:amazon_clone/models/product_model.dart';
import 'package:amazon_clone/widgets/loader_widget.dart';
import 'package:amazon_clone/widgets/single_product_net.dart';
import 'package:flutter/material.dart';


class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {

  final AdminServices adminServices=AdminServices();
  List<Product>? products=[];

  @override
  void initState() {
    super.initState();
    fetchProduct();
  }

  void fetchProduct()async{
    products= await adminServices.getProducts(context);
    setState(() {
      
    });
  }

  void deleteProducts(Product product,int index){
    adminServices.deleteProduct(
      context: context, 
      product: product, 
      onSuccess: (){
        products!.removeAt(index);
        fetchProduct();
        setState(() {
          
        });
        showSnackBar(context, 'Product deleted successfully');
      }
      );

  }

  @override
  Widget build(BuildContext context) {
    return products!.isEmpty
    ? LoaderWidget(text: 'Fetching Products. Wait...',)
    :
    Scaffold(

      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2
          ), 
          itemCount: products!.length,
          itemBuilder: (context, index) {
            final productData=products![index];

            return Column(
              children: [
                SizedBox(
                  height: 140,
                  child: SingleProductNet(img:  productData.images[0]
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Text(
                        productData.name,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        ),
                        ),

                        IconButton(
                          onPressed: (){
                            deleteProducts(productData, index);
                          }, 
                          icon: Icon(Icons.delete_outlined
                          ),
                        ),
                  ],
                ),
              ],
            );
          },
          ),
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        backgroundColor: Colors.cyan[600],
        tooltip: 'Add a product',
        splashColor: Colors.cyan,
        onPressed: (){
          Navigator.pushNamed(context, '/add-products');
        },
        child: Icon(Icons.add,
        color: Colors.black,
        fontWeight: FontWeight.w500,
        ),
        
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
    );
  }
}