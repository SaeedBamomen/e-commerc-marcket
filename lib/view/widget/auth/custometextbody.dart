import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';

class CustomeTextBody extends StatelessWidget {
  final String textBody;
  const CustomeTextBody({super.key, required this.textBody});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Dimensions.width20 + 5),
      child: Text(textBody,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyText1),
    );
  }
}
