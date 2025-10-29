import 'package:flutter/material.dart';
import 'package:food_ease/cartPage.dart';
import 'package:food_ease/recipePage.dart'; // ✅ Import ajouté

class RestaurantPage extends StatefulWidget {
  final Function(List<Map<String, dynamic>>) onCartChanged;

  const RestaurantPage({super.key, required this.onCartChanged});

  @override
  State<RestaurantPage> createState() => _RestaurantPageState();
}

class _RestaurantPageState extends State<RestaurantPage> {
  int selectedTab = 0;
  Set<String> addedItems = {};

  void selectTab(int index) {
    setState(() {
      selectedTab = index;
    });
  }

  void toggleAddItem(String itemName) {
    setState(() {
      if (addedItems.contains(itemName)) {
        addedItems.remove(itemName);
      } else {
        addedItems.add(itemName);
      }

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

  void _goToCartPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CartPage(
          cartItems: addedItems
              .map(
                (name) => {
                  'name': name,
                  'price': 12.99,
                  'image': 'assets/hamburgers.jpeg',
                  'quantity': 1,
                },
              )
              .toList(),
          isUserLoggedIn: false,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------- IMAGE HEADER ----------
            Stack(
              children: [
                ClipRRect(
                  child: Image.asset(
                    'assets/restaurant.jpeg',
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 16,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
                Positioned(
                  top: 40,
                  right: 16,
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
                      'Open',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // ---------- INFO ----------
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Burger Haven",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text("American", style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  Row(
                    children: const [
                      Icon(Icons.access_time, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Text("20-30 min  "),
                      Icon(Icons.attach_money, size: 16, color: Colors.grey),
                      Text("2.99 delivery"),
                      Spacer(),
                      Icon(Icons.star, color: Colors.green, size: 18),
                      Text(" 4.8"),
                    ],
                  ),
                ],
              ),
            ),

            const Divider(),

            // ---------- TABS ----------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => selectTab(0),
                      child: Center(
                        child: Text(
                          "Menu",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: selectedTab == 0
                                ? Colors.redAccent
                                : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => selectTab(1),
                      child: Center(
                        child: Text(
                          "Recipes (1)",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: selectedTab == 1
                                ? Colors.redAccent
                                : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            if (selectedTab == 0) menuSection() else recipeSection(),

            const SizedBox(height: 30),
          ],
        ),
      ),

      // ---------- FLOATING ACTION BUTTON POUR LE PANIER ----------
      floatingActionButton: addedItems.isNotEmpty
          ? FloatingActionButton(
              onPressed: _goToCartPage,
              backgroundColor: Colors.redAccent,
              child: Stack(
                children: [
                  const Icon(
                    Icons.shopping_cart,
                    color: Colors.white,
                    size: 28,
                  ),
                  if (addedItems.isNotEmpty)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        child: Text(
                          '${addedItems.length}',
                          style: const TextStyle(
                            color: Colors.redAccent,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
            )
          : null,
    );
  }

  // ---------- MENU SECTION ----------
  Widget menuSection() {
    return Column(
      children: [
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              categoryButton("Popular", isSelected: true),
              categoryButton("Burgers"),
              categoryButton("Sides"),
              categoryButton("Drinks"),
            ],
          ),
        ),
        const SizedBox(height: 16),
        buildMenuItem(
          "Classic Cheeseburger",
          "Juicy beef patty with melted cheddar,...",
          12.99,
          "assets/hamburgers.jpeg",
        ),
        buildMenuItem(
          "Bacon Burger",
          "Crispy bacon with special sauce",
          14.99,
          "assets/hamburgers.jpeg",
        ),
        buildMenuItem(
          "Veggie Burger",
          "Fresh vegetables and plant-based patty",
          11.99,
          "assets/hamburgers.jpeg",
        ),
      ],
    );
  }

  Widget buildMenuItem(
    String name,
    String description,
    double price,
    String imagePath,
  ) {
    final bool isAdded = addedItems.contains(name);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: Image.asset(
                imagePath,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "\$$price",
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                isAdded ? Icons.check_circle : Icons.add_circle,
                color: isAdded ? Colors.green : Colors.redAccent,
                size: 32,
              ),
              onPressed: () => toggleAddItem(name),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- RECIPE SECTION ----------
  Widget recipeSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Recipepage()),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 3),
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
                      "assets/cake.jpeg",
                      width: double.infinity,
                      height: 150,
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
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        "🎥 Video",
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Perfect Chocolate Lava Cake",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Master the art of making molten chocolate dessert at home",
                      style: TextStyle(color: Colors.grey),
                    ),
                    SizedBox(height: 6),
                    Row(
                      children: [
                        Text(
                          "30 min • Easy",
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                        Spacer(),
                        Icon(Icons.star, color: Colors.amber, size: 16),
                        SizedBox(width: 4),
                        Text(
                          "4.9",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- CATEGORY BUTTON ----------
  Widget categoryButton(String text, {bool isSelected = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.redAccent : Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
