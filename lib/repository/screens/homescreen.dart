import 'package:blinkit_app/repository/screens/appliances.dart';
import 'package:blinkit_app/repository/screens/diwali.dart';
import 'package:blinkit_app/repository/screens/living.dart';
import 'package:blinkit_app/repository/screens/splash/lightscreen.dart';
import 'package:blinkit_app/repository/uihelper.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Homescreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();
  final offer = [
    {"img": "image 50.png", "text": "Lights, Diyas \n& Candles"},
    {"img": "image 51.png", "text": "Diwali \n Gifts"},
    {"img": "image 52.png", "text": "Appliances \n & Gadgets"},
    {"img": "image 53.png", "text": "Home \n & Living"},
  ];
  final grocerykitchen = [
    {"img": "image 41.png", "text": "Vegetables &\n Fruits"},
    {"img": "image 42.png", "text": "Atta,Dal &\n Rice"},
    {"img": "image 43.png", "text": "Oil,Ghee &\n Masala"},
    {"img": "image 21.png", "text": "Dairy,Bread &\n Milk"},
    {"img": "image 45.png", "text": "Biscuits&Bakery"},
  ];

  Homescreen({super.key});
  Widget _buildHorizontalList2(List<Map<String, String>> items) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,

        itemCount: items.length,
        padding: EdgeInsets.only(left: 15),
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(right: 10),
            child: Column(
              children: [
                Container(
                  height: 78,
                  width: 71,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color.fromARGB(255, 217, 235, 235),
                  ),
                  child: UiHelper.customImage(img: items[index]["img"]!),
                ),
                SizedBox(
                  height: 30,
                  width: 75,
                  child: Text(
                    items[index]["text"]!,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, top: 10, bottom: 10),
      child: Align(
        alignment: Alignment.centerLeft,

        child: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            fontFamily: 'poppins',
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildHorizontalList(List<Map<String, String>> items) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        padding: EdgeInsets.only(left: 15),
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(right: 20),
            child: Column(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () {
                    if (index == 0) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Lightscreen(data: items[index]),
                        ),
                      );
                    } else if (index == 1) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => Diwali(
                                data: items[index],
                              ), // create GiftScreen
                        ),
                      );
                    } else if (index == 2) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => Appliances(
                                data: items[index],
                              ), // create AppliancesScreen
                        ),
                      );
                    } else if (index == 3) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => Living(
                                data: items[index],
                              ), // create AppliancesScreen
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Screen for ${items[index]["text"]} not implemented yet",
                          ),
                        ),
                      );
                    }
                  },

                  child: Container(
                    width: 86,
                    height: 108,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color.fromARGB(
                        255,
                        234,
                        211,
                        211,
                      ), // Background color
                    ),

                    child: Column(
                      children: [
                        SizedBox(height: 5),
                        Text(
                          items[index]["text"]!,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 5),
                        UiHelper.customImage(img: items[index]["img"]!),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 220,
              width: double.infinity,
              color: Color(0Xfffec0505),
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
                              color: Colors.white,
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
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 200),
                          Positioned(
                            child: CircleAvatar(
                              radius: 15,
                              backgroundColor: Colors.black,
                              child: Icon(
                                Icons.person,
                                color: Colors.white,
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
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                '- Sujal Dave,Ratanada,Jodhpur(raj)',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'poppins',
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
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
            SizedBox(width: double.infinity, height: 1),
            Container(
              width: double.infinity,
              height: 220,
              color: Color(0Xfffec0505),
              child: Column(
                children: [
                  SizedBox(width: 10),
                  Row(
                    children: [
                      SizedBox(width: 10),
                      Image.asset("assets/images/image 60.png"),
                      Image.asset("assets/images/image 55.png"),

                      Text(
                        "Mega Diwali Sale",
                        style: GoogleFonts.ptSerif(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      Image.asset("assets/images/image 55.png"),
                      Image.asset("assets/images/image 60.png"),
                    ],
                  ),
                  SizedBox(height: 20),
                  _buildHorizontalList(offer),
                ],
              ),
            ),
            SizedBox(height: 30, width: 30),
            Row(
              children: [
                SizedBox(width: 20),
                Stack(
                  children: [
                    UiHelper.customImage(img: "image 54.png"),

                    Padding(
                      padding: EdgeInsets.only(top: 95, left: 65),
                      child: UiHelper.CustomButton(() {}),
                    ),
                  ],
                ),
                SizedBox(width: 20),
                Stack(
                  children: [
                    UiHelper.customImage(img: "image 57.png"),

                    Padding(
                      padding: EdgeInsets.only(top: 95, left: 65),
                      child: UiHelper.CustomButton(() {}),
                    ),
                  ],
                ),
                SizedBox(width: 20),
                Stack(
                  children: [
                    UiHelper.customImage(img: "image 63.png"),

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
                  width: 100,

                  child: Text(
                    "Golden Glass Wooden Lid Candle (Oudh)",
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                SizedBox(width: 20),
                SizedBox(
                  width: 100,

                  child: Text(
                    "Royal Gulab Jamun By Bikano",
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                SizedBox(width: 15),
                SizedBox(
                  width: 100,

                  child: Text(
                    "Bikaji Bhujia",
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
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
                  "₹79",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(width: 85),
                Text(
                  "₹79",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(width: 85),
                Text(
                  "₹79",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            _buildSectionTitle('Grocery & Kitchen'),
            _buildHorizontalList2(grocerykitchen),
          ],
        ),
      ),
    );
  }
}
