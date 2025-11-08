import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:blinkit_app/repository/uihelper.dart';

class Diwali extends StatelessWidget {
  final Map<String, String> data;
  final List<Map<String, String>> diwali = [
    {
      "img":
          "https://m.media-amazon.com/images/I/617NdPXxfML._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Assorted Tea Gift",
      "price": "₹2699",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/81oe6WCLu5L._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Diya Flower Decor",
      "price": "₹450",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/91BQgQ0zVAL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Dry Fruts",
      "price": "₹649",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/81PxikOZzqL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Elephant Tealight Candle",
      "price": "₹450",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/81aP6PTo8xL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Ganesh Idol",
      "price": "₹248",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/817p7j0CaFL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Peacock Floral",
      "price": "₹450",
    },
    {
      "img":
          "https://th.bing.com/th/id/OPAC.tVVw05pdpeyNtA474C474?w=220&h=220&c=17&o=5&dpr=1.3&pid=21.1",
      "text": "Diwali Hanging Set",
      "price": "₹566",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/71feF5d+D2L._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Home Decor  Set",
      "price": "₹780",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/91s7rC+IDBL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Rajasthani RajaRani Puppet",
      "price": "₹809",
    },
    {
      "img":
          "https://th.bing.com/th/id/OPAC.hbRf785Iih2UYg474C474?w=220&h=220&c=17&o=5&dpr=1.3&pid=21.1",
      "text": "Clab 54pics ",
      "price": "₹123",
    },
    {
      "img":
          "https://m.media-amazon.com/images/I/81deMBO3-IL._AC_UL480_FMwebp_QL65_.jpg",
      "text": "Diya OilLamp Deepak ",
      "price": "₹586",
    },
  ];

  Diwali({Key? key, required this.data}) : super(key: key);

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
