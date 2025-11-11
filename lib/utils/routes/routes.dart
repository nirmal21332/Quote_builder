import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quote_builder_app/utils/routes/routesname.dart';
import 'package:quote_builder_app/view/companyDetails.dart';
import 'package:quote_builder_app/view/homescreen.dart';
import 'package:quote_builder_app/view/quote_add_item.dart';
import 'package:quote_builder_app/view/quote_form.dart';

class Routes {
  static Route<dynamic> genrateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.homeScreen:
        return MaterialPageRoute(builder: (context) => HomeScreen());

      case RoutesName.quoteForm:
        return MaterialPageRoute(builder: (context) => QuoteForm());

      case RoutesName.quoteAddItem:
        return MaterialPageRoute(builder: (context) => QuoteAddItem());

      case RoutesName.companyDetails:
        return MaterialPageRoute(builder: (context) => CompanyDetails());

      default:
        return MaterialPageRoute(
          builder: (_) {
            return Scaffold(body: Center(child: Text('No route defined')));
          },
        );
    }
  }
}
