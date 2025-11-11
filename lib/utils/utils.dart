import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quote_builder_app/view-model/logics.dart';

class Utils {
  static CustomText({
    required String text,
    required Color color,
    int? maxLines,
    required FontWeight fontWeight,
    required double fontSize,
  }) {
    return Text(
      text,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.inter(
        color: color,
        fontWeight: fontWeight,
        fontSize: fontSize,
      ),
    );
  }

  static CustomQuote(String title, String address) {
    return Container(
      height: 70.h,
      padding: EdgeInsets.all(10),
      child: Row(
        children: [
          Container(
            height: 50.h,
            width: 50.w,
            decoration: BoxDecoration(
              color: Color(0xffE8EBF2),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(Icons.person_outline, color: Colors.black, size: 30.r),
          ),
          Padding(
            padding: EdgeInsets.only(left: 8.0.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Utils.CustomText(
                  text: title,
                  color: Colors.black,
                  maxLines: 1,
                  fontWeight: FontWeight.w600,
                  fontSize: 15.sp,
                ),

                Utils.CustomText(
                  text: address,
                  color: Color(0xff4D6699),
                  maxLines: 1,
                  fontWeight: FontWeight.w500,
                  fontSize: 10.sp,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static CustomtextFeild({
    String? hintText,
    required String upText,
    required Color filledColor,
    required Color outlineColor,
    required TextEditingController controller,
  }) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Utils.CustomText(
            text: upText,
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 13.sp,
          ),
          SizedBox(height: 10.h),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              filled: true,
              fillColor: filledColor,
              hintText: hintText,
              hintStyle: TextStyle(color: Color(0xff4D6699)),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: outlineColor),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static void CustomSnackbar(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        content: Text(
          text,
          style: GoogleFonts.inter(
            fontSize: 15.sp,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  static CustomButton(
    String text,
    Color bgColor,
    double height,
    double width,
    Color textColor,
    double fontSize,
    Function onPressed,
  ) {
    return Container(
      height: height,
      width: width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        onPressed: () => onPressed(),
        child: Center(
          child: Text(
            text,
            style: GoogleFonts.inter(
              color: textColor,
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  static CustomQuoteBar({
    required String title,
    required double quantity,
    required double discount,
    required double price,
    required double tax,
  }) {
    return Container(
      height: 70.h,
      child: Column(
        spacing: 0,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Utils.CustomText(
            text: title,
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 16.sp,
          ),

          Utils.CustomText(
            text:
                'Quantity:${quantity}, Rate: \$${price}, Discount:${discount}, Tax:${tax}%',
            color: Color(0xff4D6699),
            fontWeight: FontWeight.w500,
            fontSize: 14.sp,
          ),
        ],
      ),
    );
  }

  static customProduct(BuildContext context) {
    return Column(
      spacing: 0,
      children: [
       Padding(
         padding:EdgeInsets.symmetric(horizontal:15.0.w),
         child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Utils.CustomText(
               text: 'Product',
               color: Color(0xff4D6699),
               fontWeight: FontWeight.w600,
               fontSize: 20.sp,
             ),

             Utils.CustomText(
               maxLines: 2,
               text: 'Product Name',
               color: Colors.black,
               fontWeight: FontWeight.w500,
               fontSize: 30.sp,
             ),

             Utils.customRow('Qty: ','212'),
             Utils.customRow('Rate: ','3324'),
             Utils.customRow('Discount: ','2121'),
             Utils.customRow('Tax: ','212'),
             Utils.customRow('Total: ','34324'),

           ],
         ),
       ),


      ],
    );
  }

  static Row customRow(String title,subtitle) {
    return Row(
      children: [
        Utils.customColumn(title, subtitle),
      ],
    );
  }

  static Row customColumn(String title, subtitle) {
    return Row(
      children: [
        Utils.CustomText(
          text: title,
          color: Color(0xff4D6699),
          fontWeight: FontWeight.w500,
          fontSize:17.sp,
        ),

        Utils.CustomText(
          text: subtitle,
          color: Colors.black,
          fontWeight: FontWeight.w500,
          fontSize: 17.sp,
        ),
      ],
    );
  }
}
