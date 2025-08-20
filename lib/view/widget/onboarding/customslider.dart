import 'package:e_commerc_marckt/controller/onboarding_controller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/data/datasource/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomSliderOnBoarding extends GetView<OnboardingControllerImp> {
  const CustomSliderOnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller.pageController,
      onPageChanged: (val) {
        controller.onPageChanged(val);
      },
      itemCount: OnboardingList.length,
      itemBuilder: (context, i) => Column(
        children: [
          Text(
            OnboardingList[i].title!,
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: AppColor.black),
          ),
          SizedBox(
            height: Dimensions.height45 * 2,
          ),
          Image.asset(
            OnboardingList[i].image!,
            width: Dimensions.width45 * 5,
            height: Dimensions.height45 * 6,
            fit: BoxFit.fill,
          ),
          SizedBox(
            height: Dimensions.height20 * 3,
          ),
          Container(
              width: double.infinity,
              alignment: Alignment.center,
              child: Text(OnboardingList[i].body!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      height: Dimensions.height10 - 8,
                      color: AppColor.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 16))),
        ],
      ),
    );
  }
}
