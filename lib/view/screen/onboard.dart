import 'package:e_commerc_marckt/controller/onboarding_controller.dart';
import 'package:e_commerc_marckt/view/widget/onboarding/custombutton.dart';
import 'package:e_commerc_marckt/view/widget/onboarding/customslider.dart';
import 'package:e_commerc_marckt/view/widget/onboarding/dotcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnboardingControllerImp());
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: Column(
        children: [
          const Expanded(
            flex: 3,
            child: CustomSliderOnBoarding(),
          ),
          const SizedBox(
            height: 50,
          ),
          Expanded(
              flex: 1,
              child: Column(
                children: const [
                  CustomDotControllerOnBoarding(),
                  Spacer(
                    flex: 2,
                  ),
                  CustomButtonOnboarding()
                ],
              ))
        ],
      )),
    );
  }
}
