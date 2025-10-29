import 'package:flutter/material.dart';
import 'package:food_ease/loginDialog.dart';
import 'package:food_ease/main_navigation.dart';
import 'package:food_ease/checkout_page.dart'; // 🔥 AJOUT: Import de la CheckoutPage

class CartPage extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;
  final bool isUserLoggedIn;

  const CartPage({
    super.key,
    required this.cartItems,
    this.isUserLoggedIn = false,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  late bool isUserLoggedIn;
  late List<Map<String, dynamic>> cartItems;

  @override
  void initState() {
    super.initState();
    cartItems = widget.cartItems;
    isUserLoggedIn = widget.isUserLoggedIn;
  }

  double get subtotal =>
      cartItems.fold(0, (sum, item) => sum + item['price'] * item['quantity']);
  double get deliveryFee => cartItems.isEmpty ? 0 : 3.99;
  double get tax => subtotal * 0.1;
  double get total => subtotal + deliveryFee + tax;

  void onProceed() async {
    if (!isUserLoggedIn) {
      // 🔥 CORRECTION : Attendre le résultat de la connexion
      final result = await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );

      if (result == true) {
        // Connexion réussie
        setState(() => isUserLoggedIn = true);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Login successful ✅'),
            backgroundColor: Colors.green,
          ),
        );

        // 🔥 L'utilisateur peut maintenant continuer ses achats
        _proceedToCheckout();
      }
    } else {
      // Utilisateur déjà connecté
      _proceedToCheckout();
    }
  }

  void _proceedToCheckout() {
    // 🔥 REMPLACEMENT: Navigation vers la CheckoutPage
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckoutPage(
          cartItems: cartItems,
          subtotal: subtotal,
          deliveryFee: deliveryFee,
          tax: tax,
          total: total,
          isUserLoggedIn: isUserLoggedIn,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cart"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      backgroundColor: Colors.grey[50],
      body: cartItems.isEmpty ? _emptyCartView() : _filledCartView(),
    );
  }

  Widget _emptyCartView() => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 45,
            backgroundColor: Colors.grey[200],
            child: const Icon(
              Icons.shopping_bag_outlined,
              size: 50,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Your cart is empty",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            "Add items from a restaurant to get started",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const MainNavigation()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            ),
            child: const Text("Browse Restaurants"),
          ),
        ],
      ),
    ),
  );

  Widget _filledCartView() => Column(
    children: [
      Expanded(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              "Burger Haven",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...cartItems.map((item) => _cartItem(item)).toList(),
            const SizedBox(height: 16),
            _orderSummary(),
          ],
        ),
      ),
      Container(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: onProceed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          child: Text(
            isUserLoggedIn
                ? "Proceed to Checkout - \$${total.toStringAsFixed(2)}"
                : "Login to Checkout - \$${total.toStringAsFixed(2)}",
          ),
        ),
      ),
    ],
  );

  Widget _cartItem(Map<String, dynamic> item) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 5,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            item['image'],
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item['name'],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                "\$${item['price'].toStringAsFixed(2)}",
                style: const TextStyle(color: Colors.redAccent),
              ),
            ],
          ),
        ),
        Text("x${item['quantity']}"),
      ],
    ),
  );

  Widget _orderSummary() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 5,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Order Summary",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        _summaryRow("Subtotal", subtotal),
        _summaryRow("Delivery Fee", deliveryFee),
        _summaryRow("Tax", tax),
        const Divider(),
        _summaryRow("Total", total, isTotal: true),
      ],
    ),
  );

  Widget _summaryRow(String title, double value, {bool isTotal = false}) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            Text(
              "\$${value.toStringAsFixed(2)}",
              style: TextStyle(
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                color: isTotal ? Colors.redAccent : Colors.black,
              ),
            ),
          ],
        ),
      );
}
