import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:task/Controller/product_api.dart';
import 'package:task/Model/product_model.dart';

class ProductProvider extends ChangeNotifier {
  late final productApi = ProductApi();

  List<ProductModel> products = [];
  List<String> categories = [];
  String? selectedCategory;

  List<ProductModel> get filteredProducts {
    if (selectedCategory == null || selectedCategory == 'All') {
      return products;
    }
    return products.where((p) => p.category == selectedCategory).toList();
  }

  void getProducts() async {
    try {
      final product = await productApi.fetchProducts();
      products = product;
      products.sort((a, b) => a.price.compareTo(b.price));
      notifyListeners();
    } catch (e) {
      log('Error fetching products: $e');
    }
  }

  void getCategories() async {
    try {
      final cats = await productApi.fetchCategories();
      categories = ['All', ...cats];
      selectedCategory = 'All';
      notifyListeners();
    } catch (e) {
      log('Error fetching categories: $e');
    }
  }

  void setCategory(String? category) {
    selectedCategory = category;
    notifyListeners();
  }
}
