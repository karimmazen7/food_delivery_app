class FoodItem {
  final String name;
  final String imageUrl;
  final double price;
  final bool isFavorite;

  FoodItem({required this.name, required this.imageUrl, required this.price, this.isFavorite = false});
}

// dummyData
List<FoodItem> food = [
  FoodItem(
    name: 'Classic Burger',
    imageUrl: 'assets/images/classicBurger.jpeg',
    price: 460.00,
    isFavorite: true,
  ),
  FoodItem(
    name: 'Chicken Burger',
    imageUrl: 'assets/images/chickenBurger.jpeg',
    price: 380.00,
    isFavorite: true,
  ),
  FoodItem(
    name: 'Cheese Burger',
    imageUrl: 'assets/images/cheeseBurger.jpeg',
    price: 480.00,
  ),
  FoodItem(
    name: 'Pepperoni Pizza',
    imageUrl: 'assets/images/pepperoniPizza.jpeg',
    price: 400.00,
    isFavorite: true,
  ),
  // FoodItem(name: 'Pepperoni Pizza', imageUrl: '', price: 349.00),
  FoodItem(name: 'Pasta', imageUrl: 'assets/images/pasta.jpeg', price: 299.00),

  
];
