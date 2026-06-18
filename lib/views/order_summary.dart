import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pert23_april_26/views/payment_method.dart';
import 'package:pert23_april_26/widget/button.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Package Duration",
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
      body: Padding(padding: EdgeInsetsGeometry.symmetric(
        horizontal: 30, vertical: 20,
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: Colors.grey.shade200,
            ),
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Futsal Court A",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 15, 
                ),
                ),
                Text(
                  "Indoor || Air Conditioned",
                  style: GoogleFonts.poppins(
                    color: Colors.grey.shade600,
                  ),
                  ),
                  SizedBox(height: 15,),
                  Row(
                    children: [
                      Icon(Icons.date_range_sharp),
                      SizedBox(width: 5,),
                      Text("Date",
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade600
                      ),),
                      Spacer(),
                      Text("4 May", 
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                      )
                    ],
                  ),
                SizedBox(
                  height: 20,
                  child: Center(
                    child: Divider(
                      color: Colors.black,
                      thickness: 1.2,
                    ),
                  ),
                ),


                  Row(
                    children: [
                      Icon(Icons.hourglass_bottom),
                      SizedBox(width: 5,),
                      Text("Duration",
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade600
                      ),),
                      Spacer(),
                      Text("1 Hour", 
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                      )
                    ],
                  ),
                SizedBox(
                  height: 20,
                  child: Center(
                    child: Divider(
                      color: Colors.black,
                      thickness: 1.2,
                    ),
                  ),
                ),
                  Row(
                    children: [
                      Icon(Icons.discount),
                      SizedBox(width: 5,),
                      Text("Price per Hours",
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade600
                      ),),
                      Spacer(),
                      Text("Rp. 70.000", 
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                      )
                    ],
                  ),
                  SizedBox(height: 20
                  ),
                  Row(
                    children: [
                      Text("Subtotal (1 hour)",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade600,
                        fontSize: 15,
                      )
                      ),
                      Spacer(),
                      Text("Rp. 70,000",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Text("Service Fee",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade600,
                        fontSize: 15,
                      )
                      ),
                      Spacer(),
                      Text(
                        "Rp. 5,000",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 15
                  ),
                  Row(
                    children: [
                      Text("Total",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      )
                      ),
                      Spacer(),
                      Text(
                        "Rp. 75,000",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      )
                    ],
                  )
              ],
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
                    Text("free cancellation up to 5 hours before your booking the court",
                    style: GoogleFonts.poppins(
                      color: Colors.grey.shade600
                    ),
                    )
                  ],
                ))
              ],
            ),
          ),
          Spacer(),
          CustomButton(textButton: "Choose Payment",
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => 
                PaymentMethod() )
            );
          })
        ],
      ),
      ),
    );
  }
}