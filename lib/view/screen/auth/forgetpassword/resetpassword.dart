import 'package:e_commerc_marckt/controller/forgetpassword/resetpassword_controller.dart';
import 'package:e_commerc_marckt/core/class/handlingdataview.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/core/function/validationinput.dart';
import 'package:e_commerc_marckt/view/widget/auth/customebuttomauth.dart';
import 'package:e_commerc_marckt/view/widget/auth/custometextbody.dart';
import 'package:e_commerc_marckt/view/widget/auth/custometexttitle.dart';
import 'package:e_commerc_marckt/view/widget/auth/custumtextfeld.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => ResetPasswordControllerImp());
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundColor,
        elevation: 0.0,
        title: Text(
          "35".tr,
          style: Theme.of(context).textTheme.headline1!.copyWith(
                color: AppColor.grey,
              ),
        ),
      ),
      body: GetBuilder<ResetPasswordControllerImp>(
        builder: ((controller) => HandlingDataViewRequst(
              statusRequest: controller.statusRequest,
              widget: Container(
                padding: EdgeInsets.symmetric(
                    vertical: Dimensions.height20,
                    horizontal: Dimensions.width30),
                child: Form(
                  key: controller.formstate,
                  child: ListView(children: [
                    CustomeTextTitle(
                      textTitle: "34".tr,
                    ),
                    SizedBox(
                      height: Dimensions.height10,
                    ),
                    CustomeTextBody(
                      textBody: "34".tr,
                    ),
                    SizedBox(
                      height: Dimensions.height20,
                    ),
                    CustomTextField(
                      obscureText: controller.isshowpassword,
                      onTapIcon: () {
                        controller.showPassword();
                      },
                      isNumber: false,
                      valid: (val) {
                        return VaildationInput(val!, 5, 30, "password");
                      },
                      labelText: "19".tr,
                      hintText: "13".tr,
                      iconData: Icons.lock_outlined,
                      myController: controller.password,
                    ),
                    CustomTextField(
                      obscureText: controller.isshowpassword,
                      onTapIcon: () {
                        controller.showPassword();
                      },
                      isNumber: false,
                      valid: (val) {
                        return VaildationInput(val!, 5, 30, "password");
                      },
                      labelText: "19".tr,
                      hintText: "39".tr,
                      iconData: Icons.lock_outlined,
                      myController: controller.repassword,
                    ),
                    CustomebuttomAuth(
                      text: "33".tr,
                      onPressed: () {
                        controller.goToSuccessResetPassword();
                      },
                    )
                  ]),
                ),
              ),
            )),
      ),
    );
  }
}
