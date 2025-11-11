import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quote_builder_app/utils/quotes_list.dart';
import 'package:quote_builder_app/utils/utils.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    QuotesList.loadHomeQuotes().then((_){setState(() {

    });});

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: GestureDetector(
        onTap: () async {
          final result = await Navigator.pushNamed(context, 'quoteForm');
          // if QuoteForm returned true, rebuild to show new item
          if (result == true) {
            setState(() {});
          }
        },
        child: Container(
          width: MediaQuery.of(context).size.width * 0.4.w,
          height: 50.h,
          decoration: BoxDecoration(
            color: Color(0xff1A63EB),
            borderRadius: BorderRadius.circular(15.sp),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 50.h,
                width: 100.w,
                child: FittedBox(
                  child: Utils.CustomText(
                    text: 'New Quote',
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 10.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Color(0xffF7FAFC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Icon(Icons.arrow_back_sharp, color: Colors.black),
        title: Utils.CustomText(
          text: 'Quotes',
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 20.sp,
        ),
        centerTitle: true,
      ),

      body: ListView.separated(
        itemBuilder: (context, index) {
          return Utils.CustomQuote(
            QuotesList.quoteTitle[index],
            QuotesList.quoteAddress[index],
          );
        },
        separatorBuilder: (context, index) {
          return Divider(
            color: Color(0xffCFD9E8),
            thickness: 1,
            indent: 16.w,
            endIndent: 16.w,
          );
        },
        itemCount: QuotesList.quoteTitle.length,
      ),
    );
  }
}
