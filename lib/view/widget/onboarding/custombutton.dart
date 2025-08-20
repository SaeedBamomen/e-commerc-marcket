import 'package:e_commerc_marckt/controller/onboarding_controller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomButtonOnboarding extends GetView<OnboardingControllerImp> {
  const CustomButtonOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.height30),
      height: Dimensions.height20 * 2,
      child: MaterialButton(
        padding: EdgeInsets.symmetric(
            horizontal: Dimensions.width20 * 5, vertical: 0),
        textColor: Colors.white,
        onPressed: () {
          controller.next();
        },
        color: AppColor.primaryColoer,
        child: Text("8".tr),
      ),
    );
  }
}
