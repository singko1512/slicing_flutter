import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {
  final String textButton;
  final double heightButton;
  final double widthButton;
  final VoidCallback? onPressed;
  final Color buttonColor;
  final Color fontColor;
  final BorderRadius borderRadius;

  const CustomButton({super.key, 
  required this.textButton,
  required this.onPressed,
  this.heightButton = 50,
  this.widthButton = double.infinity,
  this.buttonColor = Colors.black,
  this.fontColor = Colors.white,
  this.borderRadius = const BorderRadius.all(Radius.circular(25)),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: heightButton,
      width: widthButton,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius,
          )
        ),
        child: Text(
          textButton, style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: fontColor,
            fontSize: 16,
          )
        )),
    );
  }
}