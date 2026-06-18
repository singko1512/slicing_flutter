import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pert23_april_26/views/payment_success.dart';
import 'payment_qris.dart';

class PaymentMethod extends StatelessWidget {
  const PaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Payment Method",
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 2,
        surfaceTintColor: Colors.white,
      ),
      body: Padding(padding: 
      EdgeInsetsGeometry.symmetric(
        horizontal: 30,),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Choose Payment",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
              ),
              SizedBox( height: 5,),
              Text("Select your Preferred payment method",
              style: GoogleFonts.poppins(
                color: Colors.grey.shade600
              ),
              ),
              SizedBox(height: 25,),
              InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(
                builder: (context) => PaymentSuccess(),),
                );
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade600,
                      width: 2),
                      borderRadius: BorderRadius.circular(20)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.shade300
                            ),
                            child: Center(
                              child: Icon(Icons.wallet,
                              size: 18,
                              ),
                            ),
                          ),
                          SizedBox(width: 10,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Pay on Location",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                              ),
                              Text("Cash Payment",
                              style:GoogleFonts.poppins(
                                color: Colors.grey,
                                fontSize: 12,
                              ) ,
                              )
                            ],
                          )
                        ],
                      ),
                      SizedBox(
                        height: 20,
                        child: Divider()
                      ),
                      Text("Pay with cash when you arrive at the location",
                      style: GoogleFonts.poppins(
                        color: Colors.grey,
                        fontSize: 12
                      ),
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25,),
              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(
                builder: (context) => PaymentQris(),),
                );
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade600,
                      width: 2),
                      borderRadius: BorderRadius.circular(20)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.shade300
                            ),
                            child: Center(
                              child: Icon(Icons.qr_code,
                              size: 18,
                              ),
                            ),
                          ),
                          SizedBox(width: 10,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Pay Via QRIS",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                              ),
                              Text("Digital Payment",
                              style:GoogleFonts.poppins(
                                color: Colors.grey,
                                fontSize: 12,
                              ) ,
                              )
                            ],
                          )
                        ],
                      ),
                      SizedBox(
                        height: 20,
                        child: Divider()
                      ),
                      Text("Scan QR code to pay instantly with your e-wallet",
                      style: GoogleFonts.poppins(
                        color: Colors.grey,
                        fontSize: 12
                      ),
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: Colors.grey.shade200,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info),
                SizedBox(width: 5,),
                Expanded(
                  child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Booking Policy",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    ),
                    Text("Your payment method can't be changed after completing the order",
                    style: GoogleFonts.poppins(
                      color: Colors.grey.shade600
                    ),
                    )
                  ],
                ))
              ],
            ),
          ),
            ],
          ),
        )
      
      ),
    );
  }
}