import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pert23_april_26/views/package_duration.dart';
import 'package:pert23_april_26/widget/button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Sport Courts",
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false, //buat tombol kembali nya di ilangin
        backgroundColor: Colors.white,
        elevation: 2,
        surfaceTintColor: Colors.white,
      ),

      body: Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 30 ,vertical:20 ),
      child: ListView.separated(
        itemBuilder: (context, index) {
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(25),
            ),
            elevation: 2,
            child: Column(
              children: [
                Container(
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(25),
                    ),
                    color: Colors.grey ,
                  )
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text("Futsal Court A",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                          ),
                          Spacer(),//ngasi jarak di abisin sampe ujung
                          Icon(Icons.star,
                          color: Colors.yellow
                          ),
                          Text("4,8", style: GoogleFonts.poppins())
                        ],
                      ),
                      Text("Indoor || Air Conditioned",
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade600,
                        fontSize : 12,
                      ),
                      ),
                      SizedBox(height: 15,),
                      Row(
                        children: [
                          Text("Rp.70.000/hour",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                          ),
                          Spacer(),
                          CustomButton(textButton: "Select",
                          onPressed: (){
                            Navigator.push(context, MaterialPageRoute(
                              builder: (context) => PackageDuration(),)
                              );
                          },
                          heightButton: 30,
                          widthButton: 120,
                          )
                        ],
                      )
                    ],
                  ),
                )
              ]
            ),
          );
        },

        separatorBuilder: (context, index) {
          return SizedBox(height: 15);
        },//pemisah antar widget

        itemCount: 5,
      ),
      ),
    );
  }
}