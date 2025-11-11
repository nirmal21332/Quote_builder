import 'package:flutter/material.dart';
import 'package:quote_builder_app/data/models/QuotesItem.dart';
import 'package:quote_builder_app/utils/utils.dart';
import 'package:quote_builder_app/view-model/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuotesList {
  // UI widgets (what you're currently using to display items)
  static List<String> quoteTitle = [];
  static List<String> quoteAddress = [];
  static List<Widget> quoteItem = [];

  static List<Widget> productDetails(BuildContext context) {
    return [
      Utils.customProduct(context),
      Utils.customProduct(context),
      Utils.customProduct(context),
      Utils.customProduct(context),
      Utils.customProduct(context),
    ];
  }

  static Future<void> loadHomeQuotes() async {
    final data = await SimpleStorage.loadHomeData();
    quoteTitle = data['titles']!;
    quoteAddress = data['addresses']!;
  }

  static Future<void> saveAdd(String title, address) async {
    quoteTitle.add(title);
    quoteAddress.add(address);

    await SimpleStorage.loadSaveData(quoteTitle, quoteAddress);
  }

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
