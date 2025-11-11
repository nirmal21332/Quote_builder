import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quote_builder_app/utils/bottom_nav.dart';
import 'package:quote_builder_app/utils/controllers.dart';
import 'package:quote_builder_app/utils/quotes_list.dart';
import 'package:quote_builder_app/utils/utils.dart';

class QuoteForm extends StatefulWidget {
  const QuoteForm({super.key});

  @override
  State<QuoteForm> createState() => _QuoteFormState();
}

class _QuoteFormState extends State<QuoteForm> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Color(0xffF7FAFC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_sharp, color: Colors.black),
        ),
        title: Utils.CustomText(
          text: 'Quotes Form',
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 20.sp,
        ),
        centerTitle: true,
      ),
      bottomNavigationBar: BottomNav.QuoteFormNav(
        context: context,
        subTotal: QuotesList.subTotal,
        tax: QuotesList.taxTotal,
        grandTotal: QuotesList.grandTotal,
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.0.w),
        child: ListView(
          children: [
            SizedBox(height: 15.h),

            Utils.CustomText(
              text: 'Client Information',
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 20.sp,
            ),
            SizedBox(height: 10.h),
            Utils.CustomtextFeild(
              upText: 'Name',
              filledColor: Color(0xffF7FAFC),
              outlineColor: Color(0xffCFD9E8),
              hintText: 'Enter Your Name/Company',
              controller: Controllers.nameController,
            ),

            SizedBox(height: 10.h),
            Utils.CustomtextFeild(
              upText: 'Address',
              filledColor: Color(0xffF7FAFC),
              outlineColor: Color(0xffCFD9E8),
              hintText: 'Enter Your Address',
              controller: Controllers.addressController,
            ),

            SizedBox(height: 10.h),
            Utils.CustomtextFeild(
              upText: 'Reference Number',
              filledColor: Color(0xffF7FAFC),
              outlineColor: Color(0xffCFD9E8),
              hintText: 'Enter Ref Number',
              controller: Controllers.referenceController,
            ),

            SizedBox(height: 20.h),
            Utils.CustomText(
              text: 'Quote Items',
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 15.sp,
            ),

            SizedBox(height: 20.h),

            if (QuotesList.quoteItem.isEmpty)
              Center(
                child: Text('No items yet', style: TextStyle(fontSize: 14.sp)),
              )
            else
              Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return QuotesList.quoteItem[index];
                  },
                  separatorBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                    );
                  },
                  itemCount: QuotesList.quoteItem.length,
                ),
              ),

            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: Utils.CustomButton(
                '+ Add Item',
                Color(0xffE8EBF2),
                40,
                100,
                Colors.black,
                15.sp,
                () async {
                  var result = await Navigator.pushNamed(
                    context,
                    'quoteAddItem',
                  );
                  if (result == true) {
                    setState(() {});
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
