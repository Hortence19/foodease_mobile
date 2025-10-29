import 'package:flutter/material.dart';
import 'package:food_ease/CustomBottomNavBar.dart';
import 'package:food_ease/homePage.dart';
import 'package:food_ease/searchPage.dart';
import 'package:food_ease/cartPage.dart';
import 'package:food_ease/profilePage.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  int _cartItemCount = 0;
  bool _isUserLoggedIn = false;
  final List<Map<String, dynamic>> _cartItems = [];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _updateCartCount(List<Map<String, dynamic>> items) {
    setState(() {
      _cartItemCount = items.length;
      _cartItems.clear();
      _cartItems.addAll(items);
    });
  }

  Widget _buildPage() {
    switch (_selectedIndex) {
      case 0:
        return Homepage(onCartChanged: _updateCartCount);
      case 1:
        return const Searchpage();
      case 2:
        return CartPage(cartItems: _cartItems, isUserLoggedIn: _isUserLoggedIn);
      case 3:
        return const Profilepage();
      default:
        return Homepage(onCartChanged: _updateCartCount);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildPage(),
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
        cartItemCount: _cartItemCount,
      ),
    );
  }
}
