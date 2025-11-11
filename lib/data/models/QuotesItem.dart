class QuoteItem {
  final String title;
  final double discount;
  final double tax;
  final double price;
  final double quantity;

  QuoteItem({
    required this.tax,
    required this.price,
    required this.quantity,
    required this.discount,
    required this.title,
  });

  double get subTotal {
    double discountAmount = (price * discount / 100);
    return (price - discountAmount) * 100;
  }

  double get taxAmount => subTotal * (tax / 100);

  double get totalAmount => subTotal + taxAmount;
}
