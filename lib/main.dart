// starting food delivery app
// more usful widegets (Drawer, image , gridview, bottom , navbar)
// using media query for responsive design
// more logic in food delivery app
// favorite and unfavorite logic
// conffigure and using themes
// adding new fonts to app
// working with material 3

import 'package:flutter/material.dart';
import 'package:food_delivery_app/pages/bottom_navbar.dart';
import 'package:food_delivery_app/pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: ' Belhana - Food Delivery App ',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const BottomNavBarPage(),
    );
  }
}
