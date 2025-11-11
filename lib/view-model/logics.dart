import 'package:flutter/material.dart';
import 'package:quote_builder_app/data/models/QuotesItem.dart';
import 'package:quote_builder_app/utils/controllers.dart';
import 'package:quote_builder_app/utils/quotes_list.dart';
import 'package:quote_builder_app/utils/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Logics {
  static void addQuote(BuildContext context) async {
    var title = Controllers.nameController.text.toString();
    var address = Controllers.addressController.text.toString();
    var refNumber = Controllers.referenceController.toString();

    await QuotesList.saveAdd(title, address);

    Controllers.nameController.clear();
    Controllers.addressController.clear();
    Controllers.referenceController.clear();

    final pref = await SharedPreferences.getInstance();
    pref.setStringList(title, [title, address]);

    Navigator.pop(context, true);
  }

  static void saveQuote(BuildContext context) {
    final product = Controllers.productController.text.trim();
    final quantityStr = Controllers.quantityController.text.trim();
    final priceStr = Controllers.priceController.text.trim();
    final discountStr = Controllers.discountController.text.trim();
    final taxStr = Controllers.taxController.text.trim();

    if (product.isEmpty ||
        quantityStr.isEmpty ||
        priceStr.isEmpty ||
        discountStr.isEmpty ||
        taxStr.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all item fields')),
      );
      return;
    }

    double price = double.parse(priceStr);
    double quantity = double.parse(quantityStr);
    double discount = double.parse(discountStr);
    double tax = double.parse(taxStr);

    // 1) add data model (for calculations)

    QuotesList.quoteItems.add(
      QuoteItem(
        tax: tax,
        price: price,
        quantity: quantity,
        discount: discount,
        title: product,
      ),
    );

    // 2) add UI widget (so your existing UI shows the added item)

    // Assuming Utils.CustomQuoteBar is a Widget that you want to show:
    QuotesList.quoteItem.add(
      Utils.CustomQuoteBar(
        quantity: quantity,
        price: price,
        tax: tax,
        discount: discount,
        title: product,
      ),
    );

    // 3) recompute totals and store them

    QuotesList.computeTotals();

    // clear controllers

    Controllers.taxController.clear();
    Controllers.discountController.clear();
    Controllers.priceController.clear();
    Controllers.productController.clear();
    Controllers.quantityController.clear();

    Navigator.pop(context, true);
  }

  static void companyDetails(BuildContext context) {
    Navigator.pushNamed(context, 'companyDetails');
  }
}
