import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:flutter/material.dart';

class TextSigUpOrSignIn extends StatelessWidget {
  final String textOne;
  final String textTow;
  final void Function()? onTap;

  const TextSigUpOrSignIn(
      {super.key,
      required this.textOne,
      required this.textTow,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(textOne),
        InkWell(
          onTap: onTap,
          child: Text(
            textTow,
            style: TextStyle(
                color: AppColor.primaryColoer, fontWeight: FontWeight.bold),
          ),
        )
      ],
    );
  }
}
