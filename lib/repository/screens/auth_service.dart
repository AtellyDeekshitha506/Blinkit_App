import 'dart:convert';

import 'package:http/http.dart' as http;

class Api {
  static const baseUrl = "http://192.168.1.1/api";

  static addRegister(Map rdata) async {
    print(rdata);
    var url = Uri.parse(baseUrl + "register");
    try {
      final res = await http.post(url, body: rdata);
      var data = jsonDecode(res.body.toString());
      print(data);
      if (res.statusCode == 200) {
      } else {
        print("failed to upload");
      }
    } catch (e) {
      print(e.toString());
    }
  }
}
