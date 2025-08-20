import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:flutter/material.dart';

class CustomeButtonAppBar extends StatelessWidget {
  final void Function()? onPressed;
  final String text;
  final IconData iconData;
  final bool? active;
  const CustomeButtonAppBar(
      {super.key,
      required this.text,
      required this.iconData,
      this.onPressed,
      required this.active});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            iconData,
            color: active == true ? AppColor.secnPrimaryColoer : AppColor.black,
          ),
          // Text(
          //   text,
          //   style: TextStyle(
          //       color: active == true
          //           ? AppColor.secnPrimaryColoer
          //           : AppColor.black),
          // ),
        ],
      ),
    );
  }
}
