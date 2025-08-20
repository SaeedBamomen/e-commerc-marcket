import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';

class CustomebuttomAuth extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  const CustomebuttomAuth({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.height15),
      child: MaterialButton(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Dimensions.radius20)),
        padding: EdgeInsets.symmetric(vertical: Dimensions.height15 - 2),
        onPressed: onPressed,
        color: AppColor.primaryColoer,
        textColor: Colors.white,
        child: Text(text),
      ),
    );
// MaterialButton
  }
}
