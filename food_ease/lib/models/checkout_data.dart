class CheckoutData {
  final String deliveryType;
  final String address;
  final String paymentMethod;
  final List<Map<String, dynamic>> cartItems;
  final double subtotal;
  final double deliveryFee;
  final double tax;
  final double total;

  CheckoutData({
    required this.deliveryType,
    required this.address,
    required this.paymentMethod,
    required this.cartItems,
    required this.subtotal,
    required this.deliveryFee,
    required this.tax,
    required this.total,
  });

  // Optionnel: Méthode pour convertir en Map
  Map<String, dynamic> toMap() {
    return {
      'deliveryType': deliveryType,
      'address': address,
      'paymentMethod': paymentMethod,
      'cartItems': cartItems,
      'subtotal': subtotal,
      'deliveryFee': deliveryFee,
      'tax': tax,
      'total': total,
    };
  }

  // Optionnel: Méthode pour créer depuis une Map
  factory CheckoutData.fromMap(Map<String, dynamic> map) {
    return CheckoutData(
      deliveryType: map['deliveryType'],
      address: map['address'],
      paymentMethod: map['paymentMethod'],
      cartItems: List<Map<String, dynamic>>.from(map['cartItems']),
      subtotal: map['subtotal'],
      deliveryFee: map['deliveryFee'],
      tax: map['tax'],
      total: map['total'],
    );
  }
}
