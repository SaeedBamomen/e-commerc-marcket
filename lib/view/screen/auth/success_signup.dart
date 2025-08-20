import 'package:e_commerc_marckt/controller/auth/successsignup_controller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/view/widget/auth/customebuttomauth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuccessSignUp extends StatelessWidget {
  const SuccessSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    SuccesseSignUpControllerImp controller =
        Get.put(SuccesseSignUpControllerImp());
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundColor,
        elevation: 0.0,
        title: Text(
          "32".tr,
          style: Theme.of(context).textTheme.headline1!.copyWith(
                color: AppColor.grey,
              ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(Dimensions.height15),
        child: Center(
          child: Column(children: [
            Icon(
              Icons.check_circle_outline,
              color: AppColor.primaryColoer,
              size: Dimensions.width20 * 10,
            ),
            Text("28".tr, style: Theme.of(context).textTheme.headline1),
            //Text("...."),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: CustomebuttomAuth(
                text: "31".tr,
                onPressed: () {
                  //يمكن ارجعة الى الصفحة الرئسية
                  controller.goToLigInPage();
                },
              ),
            ),
            SizedBox(
              height: Dimensions.height30 + 5,
            )
          ]),
        ),
      ),
    );
  }
}
