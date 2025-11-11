import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quote_builder_app/utils/utils.dart';
import 'package:quote_builder_app/view-model/logics.dart';

class BottomNav {
  static Widget QuoteFormNav({
    required BuildContext context,
    required double subTotal,
    tax,
    grandTotal,
  }) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.3.h,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.0.w, vertical: 15.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Utils.CustomText(
              text: 'Summary',
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 18.sp,
            ),

            Column(
              children: [
                BottomNav.CustomRow('Subtotal', subTotal),
                SizedBox(height: 5.h),
                BottomNav.CustomRow('Tax', tax),
                SizedBox(height: 5.h),
                BottomNav.CustomRow('Grand Total', grandTotal),
              ],
            ),

            Utils.CustomButton(
              'Done',
              Color(0xff1A63EB),
              50,
              MediaQuery.of(context).size.width * 0.9,
              Colors.white,
              15.sp,
              () => Logics.addQuote(context),
            ),
          ],
        ),
      ),
    );
  }

  static CustomRow(String title, double number) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Utils.CustomText(
          text: title,
          color: Color(0xff4D6699),
          fontWeight: FontWeight.w400,
          fontSize: 13.sp,
        ),

        Utils.CustomText(
          text: '\$${number.toString()}',
          color: Colors.black,
          fontWeight: FontWeight.w500,
          fontSize: 13.sp,
        ),
      ],
    );
  }
}
