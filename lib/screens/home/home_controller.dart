import 'dart:convert';

import 'package:http/http.dart' as http;

class HomeController {
  static Future<List<String>> getCategoryList() async {
    print("******************");
    try {
      var response = await http.get(
        Uri.parse("https://dummyjson.com/products/category-list"),
      );
      // final data = jsonDecode(response.body);
      final data = jsonDecode(response.body);
      List<String> categories = List<String>.from(data);
      return categories;
    } catch (e) {
      print('Error: $e');
      return [];
    }
  }

  static Future<List<dynamic>> getProductList() async {
    try {
      var response = await http.get(
        Uri.parse("https://dummyjson.com/products"),
      );
      final data = jsonDecode(response.body);

      // prouct list data
      List<dynamic> products = data['products'];
      return products;
    } catch (e) {
      print('Error: $e');
      return [];
    }
  }

  static Future<dynamic> getProductDetail(String id) async {
    try {
      var response = await http.get(
        Uri.parse("https://dummyjson.com/products/$id"),
      );
      final data = jsonDecode(response.body);
      return data;
    } catch (e) {}
  }
}
