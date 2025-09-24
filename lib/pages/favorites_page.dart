import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/food_item.dart';
import 'package:food_delivery_app/widgets/favorite_item.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});
  
  @override
  Widget build(BuildContext context) {
    final favoriteFood = food.where((foodItem) => foodItem.isFavorite == true);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          children: favoriteFood
              .map((k) => FavoriteItem(foodItem: k))
              .toList(),
          // [

          // Expanded(
          //   child: ListView.builder(
          //     itemCount: food.length,
          //     itemBuilder: (context, index) => FavoriteItem(favoriteItem: food[index]),
          //   ),
          // ),

          //  ],
        ),
      ),
    );
  }
}
