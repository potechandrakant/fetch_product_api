import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task/Controller/product_provider.dart';
import 'package:task/View/product_list.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ProductProvider(),
      child: ProductList(),
    ),
  );
}
