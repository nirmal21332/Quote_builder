import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quote_builder_app/utils/quotes_list.dart';
import 'package:quote_builder_app/utils/utils.dart';

class CompanyDetails extends StatefulWidget {
  CompanyDetails({super.key});

  @override
  State<CompanyDetails> createState() => _CompanyDetailsState();
}

class _CompanyDetailsState extends State<CompanyDetails> {
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: GestureDetector(
          onTap: (){Navigator.pop(context);},
          child: Icon(Icons.arrow_back_sharp, color: Colors.black),
        ),
        title: Utils.CustomText(
          text: 'Quote Preview',
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 20.sp,
        ),
        centerTitle: true,
      ),

      body: ListView(
        children: [
          Utils.CustomQuote('Nirmal', 'Nirmal'),

      Divider(
        color: Color(0xffCFD9E8),
        thickness: 1,
        indent: 16.w,
        endIndent: 16.w,
      ),

          ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap:true,
            itemBuilder: (context, index) {
              return QuotesList.productDetails(context)[index];
            },
            separatorBuilder: (context, index) {
              return Divider(
                color: Color(0xffCFD9E8),
                thickness: 1,
                indent: 16.w,
                endIndent: 16.w,
              );
            },
            itemCount: QuotesList.productDetails(context).length,
          ),
        ],
      ),
    );
  }
}
