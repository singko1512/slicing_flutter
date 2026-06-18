import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pert23_april_26/views/order_summary.dart';

class PackageDuration extends StatelessWidget {
  const PackageDuration({super.key});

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
        vertical: 20,
        horizontal: 30,
      ),
      child:ListView.separated(
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => OrderSummary(),),
                );
            },
            child: Container(
              width: double.infinity,
              padding:EdgeInsets.all(12) ,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey.shade600,
                  width: 1.5
                ),
                borderRadius: BorderRadius.circular(20)
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text("1 Hour", style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                    ),
                    Spacer(),
                    Text("Rp. 70.000",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),
                    )
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      Text("Perfect for Training", style: GoogleFonts.poppins(
                        fontSize: 15,
                        color: Colors.grey.shade600
                      ),
                    ),
                    Spacer(),
                    Text("per session",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      color: Colors.grey.shade600
                    ),
                    )
                    ],
                  )
                ],
              ),
            ),
          );
        }, 
        separatorBuilder: (context, index) {
          return SizedBox(
            height: 12
          );
        }, 
        itemCount: 3
        ),
      ),
    );
  }
}