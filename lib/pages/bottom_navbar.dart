import 'package:flutter/material.dart';
import 'package:food_delivery_app/pages/favorites_page.dart';
import 'package:food_delivery_app/pages/home_page.dart';

class BottomNavBarPage extends StatefulWidget {
  const BottomNavBarPage({super.key});

  @override
  State<BottomNavBarPage> createState() => _BottomNavBarPageState();
}

class _BottomNavBarPageState extends State<BottomNavBarPage> {
  int selectedIndex = 0;

  void onItemTapped(int newIndex) {
    setState(() {
      selectedIndex = newIndex;
    });

  
  }
  List<Widget> bodyPages = const [
      HomePage(),
      FavoritePage(),
       Center(child: Text('Profile Page')),
    ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        // default is 0
        // box shadow
        elevation: 0,

        backgroundColor: Colors.grey[100],
        foregroundColor: Colors.black,
        title: const Text(
          'Belhana',
          style: TextStyle(fontWeight: FontWeight.w400),
        ),
      ),
      drawer: const Drawer(child: Center(child: Text('Belhana Drawer Menu'))),

      body: bodyPages[selectedIndex] ,

      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: selectedIndex,
        selectedItemColor: Colors.deepOrange,
        onTap: onItemTapped,
      ),
    );
  }
}
