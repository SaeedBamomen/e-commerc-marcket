import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/core/constant/name_routes.dart';
import 'package:e_commerc_marckt/core/localization/changelocal.dart';
import 'package:e_commerc_marckt/view/widget/language/custombuttonlang.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Language extends GetView<LocaleController> {
  const Language({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(15),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text("1".tr, style: Theme.of(context).textTheme.headline1),
          SizedBox(
            height: Dimensions.height20,
          ),
          CustomButtonLanguage(
            textButton: "Arabic",
            onPressed: () {
              controller.changeLanguage("ar");
              Get.toNamed(AppRoutesName.onBoarding);
            },
          ),
          CustomButtonLanguage(
            textButton: "English",
            onPressed: () {
              controller.changeLanguage("en");
              Get.toNamed(AppRoutesName.onBoarding);
            },
          )
        ]),
      ),
    );
  }
}
