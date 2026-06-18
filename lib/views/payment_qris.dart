import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pert23_april_26/views/payment_success.dart';
import 'package:pert23_april_26/widget/button.dart';

class PaymentQris extends StatelessWidget {
  const PaymentQris({super.key});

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
      body: Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 30),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Payment Amount",
            style:GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ) ,
            ),
            Text("RP.75.000",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
            ),
            SizedBox(height: 20,),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.grey.shade300,
              ),
              child: Icon(Icons.qr_code_2_sharp, size: 200,),
            ),
            SizedBox(height: 20,),
            Text("Scan to Pay",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
            ),
            Text("Point your camera at the QR code",
            style: GoogleFonts.poppins(
              color: Colors.grey.shade500
            ),
            ),
            SizedBox(height: 10,),
            Text("Open your mobile banking or e-wallet app and scan the QR code above to complete the payment",
            style: GoogleFonts.poppins(
              color: Colors.grey.shade600
            ),
            textAlign: TextAlign.center,
            ),
            SizedBox(height: 20,),
            CustomButton(textButton: "I Have Paid",
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => PaymentSuccess(),),
                );
            })
          ],
        ),
      ),
      ),
    );
  }
}