import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:blinkit_app/repository/uihelper.dart';

class Living extends StatelessWidget {
  final Map<String, String> data;
  final List<Map<String, String>> diwali = [
    {
      "img":
          "https://m.media-amazon.com/images/I/81z5h59B9ZL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "AMATA Eagle 2 Seater",
      "price": "₹5623",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/61Wi6CiPrpL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Brown Art SHOPPEE ",
      "price": "₹7892",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/419PqI7RFNL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Sheesham Wood Table",
      "price": "₹2789",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/71anmQ1LBfL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "FURNITURE",
      "price": "₹7654",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/61VvcqwA9AL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Anti_Slip Bathroom MAt",
      "price": "₹3456",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/71O4-mpcfBL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Wood Cabinet",
      "price": "₹6789",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/818yDyo4ciL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Crosscut Metal Lamp",
      "price": "₹1567",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/71Q53ZjzdDL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Zig Zag Wall Shelves",
      "price": "₹6999",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/71-dNLM2PSL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Maaz Art Wall set",
      "price": "₹8999",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/51cYlJo-HOL._AC_UL960_FMwebp_QL65_.jpg",
      "text": "DaneWood Chair Set of 2 ",
      "price": "₹16999",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/712tp2wmwDL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Coffee Table",
      "price": "1434",
    },
  ];

  Living({Key? key, required this.data}) : super(key: key);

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
