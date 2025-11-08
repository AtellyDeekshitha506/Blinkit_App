import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:blinkit_app/repository/uihelper.dart';

class Appliances extends StatelessWidget {
  final Map<String, String> data;
  final List<Map<String, String>> diwali = [
    {
      "img":
          "https://m.media-amazon.com/images/I/713NgjFAjlL._AC_UY327_FMwebp_QL65_.jpg",
      "text": "Atomberg MIxer Gringer",
      "price": "₹5999",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/61bX4w39zlL._AC_UY327_FMwebp_QL65_.jpg",
      "text": "Hafele Amber @ Slice",
      "price": "₹400",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/71PkRff5mdL._AC_UY327_FMwebp_QL65_.jpg",
      "text": "Nutripro Jucier",
      "price": "₹399",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/51DGcy8eBCL._AC_UY327_FMwebp_QL65_.jpg",
      "text": "Pigeon Kettle",
      "price": "₹999",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/61Ug9kTwzoL._AC_UY327_FMwebp_QL65_.jpg",
      "text": "Food Packets Portable Machine",
      "price": "₹599",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/61wURjcgIEL._AC_UY327_FMwebp_QL65_.jpg",
      "text": "Prestige Sandwich MAker",
      "price": "₹2999",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/71775fRr+gL._AC_UY327_FMwebp_QL65_.jpg",
      "text": "Atom 1-kg Weight MAchine",
      "price": "₹799",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/71JYBeRTEfL._AC_UY327_FMwebp_QL65_.jpg",
      "text": "Plastic Vegetable Slicer",
      "price": "₹299",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/61RZrnhu3GL._AC_UY327_FMwebp_QL65_.jpg",
      "text": "Yogurt & Curd Maker",
      "price": "₹699",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/71djacjf6BL._AC_UY327_FMwebp_QL65_.jpg",
      "text": "500ml in 1 Olive oil Sprayer ",
      "price": "₹300",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/61rvkHxRmrL._AC_UY327_FMwebp_QL65_.jpg",
      "text": "Mini Cooloer Rechageable Cooler",
      "price": "₹450",
    },
  ];

  Appliances({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          data["text"] ?? "Lights, Diya & Candles",

          style: GoogleFonts.poppins(fontSize: 20),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              itemCount: diwali.length,
              padding: EdgeInsets.all(12.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 220,
              ),
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.all(12),
                  child: Container(
                    height: 950,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.grey[200],
                    ),
                    padding: EdgeInsets.only(top: 10),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),

                          child:
                              diwali[index]["img"]!.startsWith("http")
                                  ? Image.network(
                                    diwali[index]["img"]!,
                                    height: 120,
                                    width: 120,
                                    fit: BoxFit.cover,
                                  )
                                  : Image.asset(
                                    diwali[index]["img"]!,
                                    height: 120,
                                    width: 120,
                                    fit: BoxFit.cover,
                                  ),
                        ),
                        Column(
                          children: [
                            Text(
                              diwali[index]["text"]!,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Padding(
                              padding: EdgeInsets.only(bottom: 8),
                              child: Text(
                                diwali[index]["price"]!,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: UiHelper.ADDButton(() {}),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
