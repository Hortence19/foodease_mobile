import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:food_ease/restaurantPage.dart';
import 'custom_app_bar.dart';

class Homepage extends StatefulWidget {
  final Function(List<Map<String, dynamic>>) onCartChanged;

  const Homepage({super.key, required this.onCartChanged});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int _selectedCategoryIndex = 0;
  Set<String> addedItems = {}; // items ajoutés au panier

  void _onCategoryTapped(int index) {
    setState(() {
      _selectedCategoryIndex = index;
    });
  }

  void addItemToCart(String itemName) {
    setState(() {
      addedItems.add(itemName);
      widget.onCartChanged(
        addedItems
            .map(
              (name) => {
                'name': name,
                'price': 12.99,
                'image': 'assets/hamburgers.jpeg',
                'quantity': 1,
              },
            )
            .toList(),
      );
    });
  }

  // Données pour les catégories, recettes et restaurants
  List<Map<String, String>> foodItems = [
    {"image": 'food.png', "text": 'All'},
    {"image": 'food1.png', "text": 'Burgers'},
    {"image": 'food2.png', "text": 'Pizza'},
    {"image": 'food3.png', "text": 'Sushi'},
    {"image": 'food.png', "text": 'Salad'},
  ];

  List<Map<String, String>> recipesItems = [
    {
      "image": 'recipes.png',
      "title": 'Authentic Italian Carbonara',
      "description": 'Learn to make creamy carbonara like a pro Italian chef',
      "restaurant": 'Pizza Paradise',
      "rating": '4.8',
      "price": '9.99',
    },
    {
      "image": 'recipes.png',
      "title": 'Classic Margherita Pizza',
      "description": 'Step-by-step guide to a cheesy Italian pizza',
      "restaurant": 'Pizza Paradise',
      "rating": '4.7',
      "price": '11.99',
    },
  ];

  List<Map<String, String>> restaurantItems = [
    {
      "image": 'restaurant.jpeg',
      "name": 'Burger Haven',
      "category": 'American',
      "deliveryTime": '20-30 min',
      "deliveryPrice": '2.99',
      "rating": '4.8',
    },
    {
      "image": 'restaurant.jpeg',
      "name": 'Sushi World',
      "category": 'Japanese',
      "deliveryTime": '25-35 min',
      "deliveryPrice": '3.49',
      "rating": '4.6',
    },
  ];

  // Widgets utilitaires
  Widget myContainer(String image, String text, {bool isSelected = false}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        gradient: isSelected
            ? const LinearGradient(
                colors: [Color(0xFFFF4D4D), Color(0xFFFFA726)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: isSelected ? null : Colors.grey[200],
        border: isSelected ? null : Border.all(color: Colors.grey[300]!),
      ),
      width: 106,
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/$image", width: 24, height: 24),
          const SizedBox(width: 5),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.black,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget myRecipeCard(
    String image,
    String title,
    String description,
    String restaurant,
    double rating,
    double price,
  ) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                child: Image.asset(
                  "assets/$image",
                  width: double.infinity,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(6),
                  child: const Icon(
                    Icons.play_arrow,
                    color: Colors.redAccent,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      rating.toString(),
                      style: const TextStyle(fontSize: 12),
                    ),
                    const Spacer(),
                    Text(
                      "\$$price",
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.redAccent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  restaurant,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget myRestaurantCard(
    BuildContext context,
    String image,
    String name,
    String category,
    String deliveryTime,
    double deliveryPrice,
    double rating,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                RestaurantPage(onCartChanged: widget.onCartChanged),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: Image.asset(
                    "assets/$image",
                    width: double.infinity,
                    height: 130,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "Open",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4CAF50),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.star,
                              size: 14,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              rating.toStringAsFixed(1),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    category,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 14,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        deliveryTime,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Icon(
                        Icons.attach_money,
                        size: 14,
                        color: Colors.grey,
                      ),
                      Text(
                        "\$${deliveryPrice.toStringAsFixed(2)} delivery",
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: ListView(
        children: [
          // Hero section
          Stack(
            children: [
              Image.asset(
                "assets/ob1.jpeg",
                fit: BoxFit.cover,
                width: double.infinity,
                height: 250,
              ),
              Container(
                height: 250,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFFFF4D4D).withOpacity(0.4),
                      const Color(0xFFFFA726).withOpacity(0.4),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
              Positioned.fill(
                child: ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                    child: Container(color: Colors.black.withOpacity(0.1)),
                  ),
                ),
              ),
              SizedBox(
                height: 250,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text(
                          "Find your favorite meals and order anytime, anywhere.",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            height: 1.3,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 12),
                        Text(
                          "Discover local restaurants, browse menus, and get fast delivery to your door.",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                            height: 1.4,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Top Recipes
          const SizedBox(height: 30),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Top Chef Recipes",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Learn from professional chefs",
                  style: TextStyle(color: Colors.black, fontSize: 18),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 250,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 16),
              children: recipesItems.expand((r) {
                return [
                  myRecipeCard(
                    r["image"]!,
                    r["title"]!,
                    r["description"]!,
                    r["restaurant"]!,
                    double.parse(r["rating"]!),
                    double.parse(r["price"]!),
                  ),
                  const SizedBox(width: 12),
                ];
              }).toList(),
            ),
          ),

          // Categories
          const SizedBox(height: 30),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Browse by Category",
              style: TextStyle(
                color: Colors.black,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 60,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 16),
              children: foodItems.asMap().entries.map((entry) {
                final index = entry.key;
                final food = entry.value;
                return GestureDetector(
                  onTap: () => _onCategoryTapped(index),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: myContainer(
                      food["image"]!,
                      food["text"]!,
                      isSelected: _selectedCategoryIndex == index,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          // Restaurants
          const SizedBox(height: 30),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Popular Restaurants",
              style: TextStyle(
                color: Colors.black,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Column(
            children: restaurantItems.map((r) {
              return Column(
                children: [
                  myRestaurantCard(
                    context,
                    r["image"]!,
                    r["name"]!,
                    r["category"]!,
                    r["deliveryTime"]!,
                    double.parse(r["deliveryPrice"]!),
                    double.parse(r["rating"]!),
                  ),
                  const SizedBox(height: 15),
                ],
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
