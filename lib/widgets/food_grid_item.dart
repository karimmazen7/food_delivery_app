import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/food_item.dart';

class FoodGridItem extends StatefulWidget {
  final FoodItem foodItem;
  const FoodGridItem({super.key, required this.foodItem});

  @override
  State<FoodGridItem> createState() => _FoodGridItemState();
}

class _FoodGridItemState extends State<FoodGridItem> {
  bool isFav = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  widget.foodItem.imageUrl,
                  height: MediaQuery.of(context).size.height * 0.1,
                  fit: BoxFit.contain,
                  width: MediaQuery.of(context).size.width * 0.3,
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(18.0),
                      ),
                      child: InkWell(
                        onTap: () => setState(() => isFav = !isFav),
                        child: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: Colors.deepOrange,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8.0),
            Text(
              widget.foodItem.name,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
            ),
            const SizedBox(height: 4.0),
            Text(
              'EGP ${widget.foodItem.price}',
              //  'EGP ${food[index].price}', when using directly from list in home_page.dart
              style: const TextStyle(
                color: Colors.deepOrange,
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
