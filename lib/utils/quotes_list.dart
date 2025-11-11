import 'package:flutter/material.dart';
import 'package:quote_builder_app/data/models/QuotesItem.dart';

class QuotesList {
  // UI widgets (what you're currently using to display items)
  static List<Widget> quotesList = [];
  static List<Widget> quoteItem = [];

  static List<QuoteItem> quoteItems = [];

  static double subTotal = 0.0;
  static double taxTotal = 0.0;
  static double grandTotal = 0.0;

  static void computeTotals() {
    subTotal = quoteItems.fold(0.0, (double sum, item) => sum + item.subTotal);
    taxTotal = quoteItems.fold(0.0, (double sum, item) => sum + item.taxAmount);
    grandTotal = subTotal + taxTotal;
  }
}
