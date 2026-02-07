import 'dart:convert';
import 'package:flutter_machine_test/product_list/model/product_model.dart';
import 'package:http/http.dart' as http;


class ApiService {
  static const String baseUrl = 'https://fakestoreapi.com/products';

  static Future<List<ProductModel>> fetchProducts() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}
