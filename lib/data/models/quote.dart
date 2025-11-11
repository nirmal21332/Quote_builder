import 'package:quote_builder_app/data/models/QuotesItem.dart';

class Quote {
  Quote({
    required this.address,
    required this.companyName,
    required this.items,
  });

  final String companyName, address;
  final List<QuoteItem> items;
}
