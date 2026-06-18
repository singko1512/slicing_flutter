import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pert23_april_26/views/home_page.dart';
import 'package:pert23_april_26/widget/button.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 20,),
              Text ("Court Booking",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
              ),
              SizedBox(height: 20,),
              Text (
                textAlign: TextAlign.center,
                "Book Your Field, Play Your Game! Rent top-quality sports fields in minutes. Fast booking, secure payments, and prime locations near you. Start now!",
              style: GoogleFonts.poppins(
                fontSize: 15,
              ),
              ),
              SizedBox( height: 30),
              CustomButton(
              textButton: "Start",
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => 
                HomePage(),)
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}