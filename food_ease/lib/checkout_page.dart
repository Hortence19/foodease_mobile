import 'package:flutter/material.dart';
import 'package:food_ease/loginDialog.dart';
import 'package:food_ease/main_navigation.dart';

class CheckoutPage extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;
  final double subtotal;
  final double deliveryFee;
  final double tax;
  final double total;
  final bool isUserLoggedIn;

  const CheckoutPage({
    super.key,
    required this.cartItems,
    required this.subtotal,
    required this.deliveryFee,
    required this.tax,
    required this.total,
    required this.isUserLoggedIn,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  String _selectedDeliveryType = "Delivery";
  String _selectedAddress = "Home";
  String _selectedPaymentMethod = "Credit / Debit Card";
  bool _isProcessing = false;

  final Map<String, String> _addresses = {
    "Home": "122 Main Street, Apt 48",
    "Work": "456 Business Ave, Suite 100",
    "Other": "789 Park Road, Unit 5",
  };

  void _onPlaceOrder() async {
    if (!widget.isUserLoggedIn) {
      // Rediriger vers la page de connexion
      final result = await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );

      if (result == true) {
        // Connexion réussie, continuer avec la commande
        _processOrder();
      }
    } else {
      // Utilisateur déjà connecté, traiter la commande
      _processOrder();
    }
  }

  void _processOrder() {
    setState(() {
      _isProcessing = true;
    });

    // Simuler le traitement de la commande
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isProcessing = false;
      });

      // Afficher la confirmation de commande
      _showOrderConfirmation();
    });
  }

  void _showOrderConfirmation() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Order Placed!"),
          content: const Text(
            "Your order has been successfully placed. You will receive a confirmation email shortly.",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MainNavigation(),
                  ),
                  (route) => false,
                );
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      backgroundColor: Colors.grey[50],
      body: _isProcessing ? _loadingView() : _checkoutForm(),
    );
  }

  Widget _loadingView() => const Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircularProgressIndicator(color: Colors.redAccent),
        SizedBox(height: 16),
        Text("Processing your order..."),
      ],
    ),
  );

  Widget _checkoutForm() => SingleChildScrollView(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Delivery Type Section
        _buildSection(
          title: "Delivery Type",
          children: [
            _buildOptionTile(
              title: "Delivery",
              subtitle: "Get it delivered to your door",
              value: "Delivery",
              groupValue: _selectedDeliveryType,
              onChanged: (value) {
                setState(() {
                  _selectedDeliveryType = value!;
                });
              },
            ),
            _buildOptionTile(
              title: "Pickup",
              subtitle: "Pick it up yourself",
              value: "Pickup",
              groupValue: _selectedDeliveryType,
              onChanged: (value) {
                setState(() {
                  _selectedDeliveryType = value!;
                });
              },
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Delivery Address Section (only show if delivery is selected)
        if (_selectedDeliveryType == "Delivery") ...[
          _buildSection(
            title: "Delivery Address",
            children: [
              ..._addresses.entries
                  .map(
                    (entry) => _buildAddressTile(
                      title: entry.key,
                      address: entry.value,
                      isSelected: _selectedAddress == entry.key,
                      onTap: () {
                        setState(() {
                          _selectedAddress = entry.key;
                        });
                      },
                    ),
                  )
                  .toList(),
            ],
          ),
          const SizedBox(height: 24),
        ],

        // Payment Method Section
        _buildSection(
          title: "Payment Method",
          children: [
            _buildOptionTile(
              title: "Credit / Debit Card",
              subtitle: "Pay with your card",
              value: "Credit / Debit Card",
              groupValue: _selectedPaymentMethod,
              onChanged: (value) {
                setState(() {
                  _selectedPaymentMethod = value!;
                });
              },
            ),
            _buildOptionTile(
              title: "Mobile Money",
              subtitle: "Pay via mobile wallet",
              value: "Mobile Money",
              groupValue: _selectedPaymentMethod,
              onChanged: (value) {
                setState(() {
                  _selectedPaymentMethod = value!;
                });
              },
            ),
            _buildOptionTile(
              title: "Cash on Delivery",
              subtitle: "Pay when you receive",
              value: "Cash on Delivery",
              groupValue: _selectedPaymentMethod,
              onChanged: (value) {
                setState(() {
                  _selectedPaymentMethod = value!;
                });
              },
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Order Summary Section
        _buildOrderSummary(),

        const SizedBox(height: 24),

        // Place Order Button
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 16),
          child: ElevatedButton(
            onPressed: _onPlaceOrder,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: Text(
              widget.isUserLoggedIn
                  ? "Place Order - \$${widget.total.toStringAsFixed(2)}"
                  : "Login to Place Order - \$${widget.total.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) => Container(
    width: double.infinity,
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
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    ),
  );

  Widget _buildOptionTile({
    required String title,
    required String subtitle,
    required String value,
    required String groupValue,
    required Function(String?) onChanged,
  }) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        Radio<String>(
          value: value,
          groupValue: groupValue,
          onChanged: onChanged,
          activeColor: Colors.redAccent,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _buildAddressTile({
    required String title,
    required String address,
    required bool isSelected,
    required VoidCallback onTap,
  }) => GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isSelected ? Colors.redAccent.withOpacity(0.1) : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSelected ? Colors.redAccent : Colors.grey[300]!,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.location_on,
            color: isSelected ? Colors.redAccent : Colors.grey,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.redAccent : Colors.black,
                  ),
                ),
                Text(
                  address,
                  style: TextStyle(
                    color: isSelected ? Colors.redAccent : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          if (isSelected) Icon(Icons.check_circle, color: Colors.redAccent),
        ],
      ),
    ),
  );

  Widget _buildOrderSummary() => Container(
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
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        // Items List
        ...widget.cartItems
            .map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        "${item['quantity']}x ${item['name']}",
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                    Text(
                      "\$${(item['price'] * item['quantity']).toStringAsFixed(2)}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            )
            .toList(),

        const Divider(height: 20),

        // Summary Rows
        _buildSummaryRow("Subtotal", widget.subtotal),
        _buildSummaryRow("Delivery Fee", widget.deliveryFee),
        _buildSummaryRow("Tax", widget.tax),

        const Divider(height: 20),

        // Total
        _buildSummaryRow("Total", widget.total, isTotal: true),
      ],
    ),
  );

  Widget _buildSummaryRow(String title, double value, {bool isTotal = false}) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                fontSize: isTotal ? 16 : 14,
              ),
            ),
            Text(
              "\$${value.toStringAsFixed(2)}",
              style: TextStyle(
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                fontSize: isTotal ? 16 : 14,
                color: isTotal ? Colors.redAccent : Colors.black,
              ),
            ),
          ],
        ),
      );
}
