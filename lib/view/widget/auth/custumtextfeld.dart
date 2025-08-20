import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final String labelText;
  final bool isNumber;
  final bool? obscureText;
  final IconData iconData;
  final TextEditingController? myController;
  final String? Function(String?) valid;
  final void Function()? onTapIcon;
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.iconData,
    required this.myController,
    required this.valid,
    required this.isNumber,
    this.obscureText,
    this.onTapIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.height20 + 5),
      child: TextFormField(
        obscureText: obscureText == null || obscureText == false ? false : true,
        keyboardType: isNumber
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        validator: valid,
        controller: myController,
        decoration: InputDecoration(
            floatingLabelBehavior: FloatingLabelBehavior.always,
            contentPadding: EdgeInsets.symmetric(
                vertical: Dimensions.height10 - 5,
                horizontal: Dimensions.width30),
            hintText: hintText,
            hintStyle: TextStyle(fontSize: Dimensions.font16 - 2),
            label: Container(
                margin: EdgeInsets.symmetric(horizontal: Dimensions.width10),
                child: Text(labelText)),
            suffixIcon: InkWell(
              onTap: onTapIcon,
              child: Icon(iconData),
            ),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(Dimensions.radius30))),
      ),
    );
  }
}
