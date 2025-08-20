import 'package:flutter/material.dart';

class CustomeTextTitle extends StatelessWidget {
  final String textTitle;
  const CustomeTextTitle({super.key, required this.textTitle});

  @override
  Widget build(BuildContext context) {
    return Text(textTitle,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headline2);
  }
}
