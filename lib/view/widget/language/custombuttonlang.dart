import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';

class CustomButtonLanguage extends StatelessWidget {
  final void Function()? onPressed;
  final String textButton;
  const CustomButtonLanguage(
      {super.key, required this.textButton, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Dimensions.width20 * 5),
      width: double.infinity,
      child: MaterialButton(
        textColor: Colors.white,
        color: AppColor.primaryColoer,
        onPressed: onPressed,
        child: Text(
          textButton,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
