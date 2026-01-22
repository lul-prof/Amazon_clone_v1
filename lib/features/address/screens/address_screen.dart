import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/constants/utils.dart';
import 'package:amazon_clone/providers/user_provider.dart';
import 'package:amazon_clone/widgets/address_box.dart';
import 'package:amazon_clone/widgets/custom_button.dart';
import 'package:amazon_clone/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pay/pay.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final TextEditingController flatController=TextEditingController();
  final TextEditingController streetController=TextEditingController();
  final TextEditingController pinCodeController=TextEditingController();
  final TextEditingController townController=TextEditingController();

  @override
  void dispose() {

    super.dispose();
    flatController.dispose();
    streetController.dispose();
    pinCodeController.dispose();
    townController.dispose();
  }

  final _paymentItems = [
      PaymentItem(
        label: 'Total',
        amount: '99.99',
        status: PaymentItemStatus.final_price,
      )
    ];

  void onApplePayResult(paymentResult) {
  // Send the resulting Apple Pay token to your server / PSP
}

void onGooglePayResult(paymentResult) {
  // Send the resulting Google Pay token to your server / PSP
}  


  GlobalKey addressKey=GlobalKey();
  @override
  Widget build(BuildContext context) {
    var address=context.watch<UserProvider>().user.address;
    
    return Scaffold(
      backgroundColor: GlobalVariables.greyBackgroundCOlor,

      appBar: PreferredSize(

        preferredSize: Size.fromHeight(65.0), 
        child: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: GlobalVariables.appBarGradient
            ),
          ),),),
     
      body:  SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                address.isNotEmpty?
                Column(
                  children: [
                    AddressBox(),
                    SizedBox(height: 10,),
                    Container(
                      alignment: Alignment.center,
                      child: Text('OR'),
                      )
                  ],
                )
                : SizedBox(),
                SizedBox(height: 10,),
                     Form(
                        key: addressKey,
                        child: Column(
                          children: [
                            CustomTextField(
                              controller: flatController,
                              hintText: 'Flat,House no. Building',
                              ),
                            
                            SizedBox(height: 10.0,),
                      
                            CustomTextField(
                              controller: streetController,
                              hintText: 'Area, Street',
                              ),
                      
                            SizedBox(height: 10.0,),
                      
                            CustomTextField(
                              controller: pinCodeController,
                              hintText: 'Pincode',
                              ),
                              
                            SizedBox(height: 10.0,),  
          
                            CustomTextField(
                              controller: townController,
                              hintText: 'Pincode',
                              ),

                          SizedBox(height: 10,),
                          CustomButton(
                            text: 'Pay Now', 
                            onTap: (){
                              showSnackBar(context, 'Payment processing...');
                            }
                            ),    

                          /*
                          
                          ApplePayButton(
                            paymentConfiguration: PaymentConfiguration.fromJsonString('applepay.json'),
                            paymentItems: _paymentItems,
                            style: ApplePayButtonStyle.black,
                            type: ApplePayButtonType.buy,
                            margin: const EdgeInsets.only(top: 15.0),
                            onPaymentResult: onApplePayResult,
                            loadingIndicator: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                          */
                          /*

                          GooglePayButton(
                            paymentConfiguration: PaymentConfiguration.fromJsonString(address),
                            paymentItems: _paymentItems,
                            type: GooglePayButtonType.buy,
                            margin: const EdgeInsets.only(top: 15.0),
                            onPaymentResult: onGooglePayResult,
                            loadingIndicator: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),    
                        */
                            
                          ],
                        ),
                        ),
                    
              ],
            ),
          ),
        )
        ),
    );
  }
}