import 'package:flutter/material.dart';
import 'app.dart';
import 'services.dart';

void main() async {
  await Services.initialize();
  runApp(const BuyACoffeApp());
}
