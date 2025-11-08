import 'package:blinkit_app/repository/uihelper.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Cartscreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();
  final kitchen = [
    {"img": "image 41.png", "text": "Vegetables &\n Fruits"},
    {"img": "image 42.png", "text": "Atta,Dal &\n Rice"},
    {"img": "image 43.png", "text": "Oil,Ghee &\n Masala"},
    {"img": "image 21.png", "text": "Dairy,Bread &\n Milk"},
    {"img": "image 45.png", "text": "Biscuits&Bakery"},
  ];

  Cartscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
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
          SizedBox(height: 20),
          Image.asset("assets/images/bag.png", width: 180, height: 180),
          SizedBox(height: 10),
          Text(
            "Reordering will be easy",
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 5),
          Text(
            "Items you order will show up here so you can buy \n them again easily",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 20, width: 30),
          Row(
            children: [
              SizedBox(width: 20),
              Text(
                "Bestsellers",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 30, width: 30),
          Row(
            children: [
              SizedBox(width: 20),
              Stack(
                children: [
                  UiHelper.customImage(img: "image 44.png"),

                  Padding(
                    padding: EdgeInsets.only(top: 95, left: 65),
                    child: UiHelper.CustomButton(() {}),
                  ),
                ],
              ),
              SizedBox(width: 20),
              Stack(
                children: [
                  UiHelper.customImage(img: "image 45.png"),

                  Padding(
                    padding: EdgeInsets.only(top: 95, left: 65),
                    child: UiHelper.CustomButton(() {}),
                  ),
                ],
              ),
              SizedBox(width: 20),
              Stack(
                children: [
                  UiHelper.customImage(img: "image 46.png"),

                  Padding(
                    padding: EdgeInsets.only(top: 95, left: 65),
                    child: UiHelper.CustomButton(() {}),
                  ),
                ],
              ),
            ],
          ),

          Row(
            children: [
              SizedBox(width: 20),
              SizedBox(
                width: 90,

                child: Text(
                  "Amul Taaza Toned Fresh Milk",
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
              SizedBox(width: 30),
              SizedBox(
                width: 90,

                child: Text(
                  "Potato(Aloo)",
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
              SizedBox(width: 20),
              SizedBox(
                width: 90,

                child: Text(
                  "Hybrid Tomato",
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            children: [
              SizedBox(width: 15),
              SizedBox(
                width: 90,

                child: Row(
                  children: [
                    Icon(Icons.timer, color: Colors.grey),
                    Text(
                      "16MINS",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  SizedBox(width: 28),
                  SizedBox(
                    width: 90,

                    child: Row(
                      children: [
                        Icon(Icons.timer, color: Colors.grey),
                        Text(
                          "16MINS",
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      SizedBox(width: 28),
                      SizedBox(
                        width: 90,

                        child: Row(
                          children: [
                            Icon(Icons.timer, color: Colors.grey),
                            Text(
                              "16MINS",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              SizedBox(width: 20),
              Text(
                "₹27",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(width: 85),
              Text(
                "₹37",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(width: 85),
              Text(
                "₹27",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
