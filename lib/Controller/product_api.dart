import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:task/Model/product_model.dart';

class ProductApi {
  static const String baseUrl = "https://fakestoreapi.com";

  static const String products = "$baseUrl/products";
  static const String product = "$baseUrl/products/";
  static const String categories = "$baseUrl/products/categories";

  Future<List<ProductModel>> fetchProducts() async {
    final response = await http.get(Uri.parse(products));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  Future<ProductModel> fetchProductById(int id) async {
    final response = await http.get(Uri.parse('$product$id'));
    if (response.statusCode == 200) {
      return ProductModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load product');
    }
  }

  Future<List<String>> fetchCategories() async {
    final response = await http.get(Uri.parse(categories));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => e.toString()).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }
}
