import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';

class CustomeTitleHome extends StatelessWidget {
  final String textTitle;
  const CustomeTitleHome({super.key, required this.textTitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: Dimensions.height10),
      child: Text(
        textTitle,
        style: TextStyle(
            fontSize: Dimensions.font20, color: AppColor.primaryColoer),
      ),
    );
  }
}
