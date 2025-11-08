import 'package:blinkit_app/repository/uihelper.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Printscreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();

  Printscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 244, 244, 181),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 220,
              width: double.infinity,
              color: Color(0XFFF7CB45),
              padding: EdgeInsets.fromLTRB(15, 20, 0, 0),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: 15),
                      SizedBox(height: 50),
                      Row(
                        children: [
                          Text(
                            'Blinkit in',
                            style: TextStyle(
                              fontSize: 15,
                              fontFamily: 'poppins-Bold',
                              fontWeight: FontWeight.w900,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          Text(
                            '16 minutes',
                            style: TextStyle(
                              fontSize: 24,
                              fontFamily: 'poppins',
                              fontWeight: FontWeight.w900,
                              color: const Color.fromARGB(255, 35, 35, 35),
                            ),
                          ),
                          SizedBox(width: 200),
                          Positioned(
                            child: CircleAvatar(
                              radius: 15,
                              backgroundColor: const Color.fromARGB(
                                255,
                                254,
                                249,
                                249,
                              ),
                              child: Icon(
                                Icons.person,
                                color: Colors.black,
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'HOME',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'poppins',
                                  fontWeight: FontWeight.w900,
                                  color: const Color.fromARGB(255, 35, 35, 35),
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                '- Sujal Dave,Ratanada,Jodhpur(raj)',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'poppins',
                                  fontWeight: FontWeight.bold,
                                  color: const Color.fromARGB(255, 35, 35, 35),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Positioned(
                            bottom: 30,
                            left: 20,
                            child: UiHelper.CustomTextField(
                              controller: searchController,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 50),
            Text(
              'Print Store',
              style: GoogleFonts.inter(
                fontSize: 30,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              "Blinkit ensures secure prints at every stage",
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color.fromARGB(255, 156, 156, 156),
              ),
            ),
            SizedBox(height: 50),
            Row(
              children: [
                Container(
                  width: 390,
                  height: 250,

                  color: Colors.white,
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 10),

                            Text(
                              "Documents",
                              style: GoogleFonts.inter(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Color.fromARGB(255, 156, 156, 156),
                                  weight: 2,
                                ),
                                SizedBox(width: 5),

                                Text(
                                  "Price starting at rs 3/page",
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Color.fromARGB(255, 156, 156, 156),
                                  ),
                                ),
                              ],
                            ),

                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Color.fromARGB(255, 156, 156, 156),
                                  weight: 2,
                                ),
                                SizedBox(width: 5),

                                Text(
                                  "Paper quality: 70 GSM",
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Color.fromARGB(255, 156, 156, 156),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Color.fromARGB(255, 156, 156, 156),
                                  weight: 2,
                                ),
                                SizedBox(width: 5),

                                Text(
                                  "Single side prints",
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Color.fromARGB(255, 156, 156, 156),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            Container(
                              width: 125,
                              height: 40,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.green,
                              ),
                              child: TextButton(
                                onPressed: () {
                                  print("Button Pressed!");
                                },
                                child: Text(
                                  "Upload Files",
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(width: 30),
                      Image.asset(
                        "assets/images/image 62.png",
                        fit: BoxFit.contain,
                        height: 170,
                        width: 150,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
