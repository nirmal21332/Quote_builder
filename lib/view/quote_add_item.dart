import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quote_builder_app/utils/controllers.dart';
import 'package:quote_builder_app/utils/utils.dart';
import 'package:quote_builder_app/view-model/logics.dart';

class QuoteAddItem extends StatelessWidget {
  const QuoteAddItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.cancel_outlined, color: Colors.black, size: 30.r),
        ),
        centerTitle: true,
        title: Utils.CustomText(
          text: 'Edit Item',
          color: Colors.black,
          fontWeight: FontWeight.w600,
          fontSize: 18.sp,
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.0.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              children: [
                Utils.CustomtextFeild(
                  upText: 'Product/Service Name',
                  filledColor: Color(0xffE8EBF2),
                  outlineColor: Color(0xffE8EBF2),
                  controller: Controllers.productController,
                ),
                SizedBox(height: 10.h),
                Utils.CustomtextFeild(
                  upText: 'Quantity',
                  filledColor: Color(0xffE8EBF2),
                  outlineColor: Color(0xffE8EBF2),
                  controller: Controllers.quantityController,
                ),

                SizedBox(height: 10.h),

                Utils.CustomtextFeild(
                  upText: 'Rate/Price',
                  filledColor: Color(0xffE8EBF2),
                  outlineColor: Color(0xffE8EBF2),
                  controller: Controllers.priceController,
                ),

                SizedBox(height: 10.h),

                Utils.CustomtextFeild(
                  upText: 'Discount %',
                  filledColor: Color(0xffE8EBF2),
                  outlineColor: Color(0xffE8EBF2),
                  controller: Controllers.discountController,
                ),

                SizedBox(height: 10.h),

                Utils.CustomtextFeild(
                  upText: 'Tax %',
                  filledColor: Color(0xffE8EBF2),
                  outlineColor: Color(0xffE8EBF2),
                  controller: Controllers.taxController,
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Utils.CustomButton(
                  'Cancel',
                  Color(0xffE8EBF2),
                  50.h,
                  110.w,
                  Colors.black,
                  15.sp,
                  () {
                    Navigator.pop(context,true);
                  },
                ),
                Utils.CustomButton(
                  'Save',
                  Color(0xff1A63EB),
                  50.h,
                  110.w,
                  Colors.white,
                  15.sp,
                  ()=>Logics.saveQuote(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
