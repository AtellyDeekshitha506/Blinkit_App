import 'package:blinkit_app/repository/uihelper.dart';
import 'package:flutter/material.dart';

class Categoryscreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();
  final grocerykitchen = [
    {"img": "image 41.png", "text": "Vegetables &\n Fruits"},
    {"img": "image 42.png", "text": "Atta,Dal &\n Rice"},
    {"img": "image 43.png", "text": "Oil,Ghee &\n Masala"},
    {"img": "image 21.png", "text": "Dairy,Bread &\n Milk"},
    {"img": "image 45.png", "text": "Biscuits&Bakery"},
  ];
  final secondgrocerykitchen = [
    {"img": "image 21.png", "text": "Dry Fruits&Cereals"},
    {"img": "image 22.png", "text": "Kitchen&Applicanes"},
    {"img": "image 23.png", "text": "Tea & Coffees"},
    {"img": "image 24.png", "text": "IceCreams & much more"},
    {"img": "image 25.png", "text": "Noodles packet Food"},
  ];
  final thirdgrocerykitchen = [
    {"img": "image 31.png", "text": "Chips&Namkeens"},
    {"img": "image 32.png", "text": "Sweets&Chocolates"},
    {"img": "image 33.png", "text": "Drinks&jucies"},
    {"img": "image 34.png", "text": "Sauces & Spreads"},
    {"img": "image 35.png", "text": "Beauty Cosmetics"},
  ];
  final fourthgrocerykitchen = [
    {"img": "image 36.png", "text": "Dry Fruits&Cereals"},
    {"img": "image 37.png", "text": "Kitchen&Applicanes"},
    {"img": "image 38.png", "text": "Tea & Coffees"},
    {"img": "image 39.png", "text": "IceCreams & much more"},
    {"img": "image 40.png", "text": "Noodles packet Food"},
  ];

  Categoryscreen({super.key});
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            _buildSectionTitle('Grocery & Kitchen'),
            _buildHorizontalList(grocerykitchen),

            // 🔹 Another Grocery & Kitchen
            _buildHorizontalList(secondgrocerykitchen),

            // 🔹 Snacks & Drinks
            _buildSectionTitle('Snacks & Drinks'),
            _buildHorizontalList(thirdgrocerykitchen),

            // 🔹 Another Snacks & Drinks
            _buildSectionTitle('Household Essentials'),
            _buildHorizontalList(fourthgrocerykitchen),

            SizedBox(height: 20), // Bottom spacing
          ],
        ),
      ),
    );
  }
}
