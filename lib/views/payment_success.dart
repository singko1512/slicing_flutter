import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pert23_april_26/views/home_page.dart';
import 'package:pert23_april_26/widget/button.dart';

class PaymentSuccess extends StatelessWidget {
  const PaymentSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 50),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.shade300,
                ),
                child: Center(child: Icon(Icons.check, size: 40)),
              ),
              SizedBox(height: 20),
              Text(
                "Booking Successful",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700,
                  fontSize: 25,
                ),
              ),
              SizedBox(height: 5),
              Text(
                "Your court has been reserved successfully",
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade500,
                  fontSize: 15,
                ),
              ),
              //CONTAINER
              SizedBox(height: 20),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.grey.shade200,
                ),
                padding: EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Booking Details",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        SizedBox(width: 5),
                        Text(
                          "Court Name",
                          style: GoogleFonts.poppins(
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Futsal Court A",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        SizedBox(width: 5),
                        Text(
                          "Date",
                          style: GoogleFonts.poppins(
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Dec 15",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        SizedBox(width: 5),
                        Text(
                          "Duration",
                          style: GoogleFonts.poppins(
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "1 Hours",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        SizedBox(width: 5),
                        Text(
                          "Payment Method",
                          style: GoogleFonts.poppins(
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "QRIS",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 30,
                      child: Center(
                        child: Divider(color: Colors.black, thickness: 3),
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          "Total Price",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp. 75,000",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              CustomButton(textButton: "Download Receipt",
              fontColor: Colors.white,
              borderRadius: BorderRadius.circular(15),
              onPressed: () {},
              ),
              SizedBox(height: 10,),
              CustomButton(textButton: "Back to home",
              borderRadius: BorderRadius.circular(15),
              buttonColor: Colors.grey.shade200,
              fontColor: Colors.black,
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(
                builder: (context) => HomePage(),),
                );
              },
              )
            ],
          ),
        ),
      ),
    );
  }
}
