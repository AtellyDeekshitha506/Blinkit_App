import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:blinkit_app/repository/uihelper.dart';

class Lightscreen extends StatelessWidget {
  final Map<String, String> data;
  final List<Map<String, String>> diwali = [
    {
      "img":
          "https://th.bing.com/th?id=OPAC.q%2fI%2banQw5vQGaw474C474&w=220&h=220&c=17&o=5&dpr=1.3&pid=21.1",
      "text": "Candles",
      "price": "₹450",
    },
    {
      "img":
          "https://th.bing.com/th/id/OPAC.RPi1H4bjjZpBkw474C474?w=220&h=220&c=17&o=5&dpr=1.3&pid=21.1",
      "text": "Fairy Lights",
      "price": "₹450",
    },
    {
      "img":
          "https://th.bing.com/th/id/OPAC.hbpivOHZDZ1Wfw474C474?w=220&h=220&c=17&o=5&dpr=1.3&pid=21.1",
      "text": "Lantern",
      "price": "₹450",
    },
    {
      "img":
          "https://th.bing.com/th?id=OPAC.yYoMh%2fOJgJw8Eg474C474&w=220&h=220&c=17&o=5&dpr=1.3&pid=21.1",
      "text": "Elephant Chariot",
      "price": "₹450",
    },
    {
      "img":
          "https://th.bing.com/th?id=OPAC.%2bpNOZ5lMU%2b%2fdEQ474C474&w=220&h=220&c=17&o=5&dpr=1.3&pid=21.1",
      "text": "Gadinfashion Home",
      "price": "₹450",
    },
    {
      "img":
          "https://th.bing.com/th/id/OPAC.ALuxDdj21M5o3A474C474?w=220&h=220&c=17&o=5&dpr=1.3&pid=21.1",
      "text": "Rangoli set",
      "price": "₹450",
    },
    {
      "img":
          "https://th.bing.com/th/id/OPAC.tVVw05pdpeyNtA474C474?w=220&h=220&c=17&o=5&dpr=1.3&pid=21.1",
      "text": "Diwali Hanging Set",
      "price": "₹450",
    },
    {
      "img":
          "https://th.bing.com/th?id=OPAC.%2fQvinTeKaOi2Kg474C474&w=220&h=220&c=17&o=5&dpr=1.3&pid=21.1",
      "text": "Craftvatika Deep  Set",
      "price": "₹450",
    },
    {
      "img":
          "https://th.bing.com/th/id/OPAC.D0CRG8Vgoce70Q474C474?w=220&h=220&c=17&o=5&dpr=1.3&pid=21.1",
      "text": "Divyakosh Set of 4",
      "price": "₹450",
    },
    {
      "img":
          "https://th.bing.com/th/id/OPAC.hbRf785Iih2UYg474C474?w=220&h=220&c=17&o=5&dpr=1.3&pid=21.1",
      "text": "Clab 54pics ",
      "price": "₹450",
    },
    {
      "img":
          "https://th.bing.com/th?id=OPAC.b8AU%2f1hq4A%2b3rQ474C474&w=220&h=220&c=17&o=5&dpr=1.3&pid=21.1",
      "text": "RN Alluring MDF Lotus Back",
      "price": "₹450",
    },
  ];

  Lightscreen({Key? key, required this.data}) : super(key: key);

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
