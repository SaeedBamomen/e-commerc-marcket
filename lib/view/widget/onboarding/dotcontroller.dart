import 'package:e_commerc_marckt/controller/onboarding_controller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/data/datasource/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomDotControllerOnBoarding extends StatelessWidget {
  const CustomDotControllerOnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardingControllerImp>(
        builder: ((controller) => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ...List.generate(
                    OnboardingList.length,
                    (index) => AnimatedContainer(
                          margin:
                              EdgeInsets.only(right: Dimensions.width10 - 5),
                          duration: const Duration(milliseconds: 900),
                          width: controller.currentPage == index
                              ? Dimensions.width20
                              : Dimensions.width10 - 4,
                          height: Dimensions.height10 - 4,
                          decoration: BoxDecoration(
                              color: AppColor.primaryColoer,
                              borderRadius: BorderRadius.circular(
                                  Dimensions.radius15 - 5)),
                        ))
              ],
            )));
  }
}
