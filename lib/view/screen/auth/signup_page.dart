import 'package:e_commerc_marckt/controller/auth/signup_controller.dart';
import 'package:e_commerc_marckt/core/class/handlingdataview.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/core/function/alertexitapp.dart';
import 'package:e_commerc_marckt/core/function/validationinput.dart';
import 'package:e_commerc_marckt/view/widget/auth/customebuttomauth.dart';
import 'package:e_commerc_marckt/view/widget/auth/custometextbody.dart';
import 'package:e_commerc_marckt/view/widget/auth/custometexttitle.dart';
import 'package:e_commerc_marckt/view/widget/auth/custumtextfeld.dart';
import 'package:e_commerc_marckt/view/widget/auth/textsigup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => SignUpControllerImp());
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundColor,
        elevation: 0.0,
        title: Text(
          "17".tr,
          style: Theme.of(context).textTheme.headline1!.copyWith(
                color: AppColor.grey,
              ),
        ),
      ),
      body: WillPopScope(
        onWillPop: alertExitApp,
        child: GetBuilder<SignUpControllerImp>(
          builder: (controller) => HandlingDataViewRequst(
            statusRequest: controller.statusRequest,
            widget: Container(
              padding: EdgeInsets.symmetric(
                  vertical: Dimensions.height20,
                  horizontal: Dimensions.width30),
              child: Form(
                key: controller.formstate,
                child: ListView(children: [
                  CustomeTextTitle(
                    textTitle: "10".tr,
                  ),
                  SizedBox(
                    height: Dimensions.height10,
                  ),
                  CustomeTextBody(
                    textBody: "24".tr,
                  ),
                  SizedBox(
                    height: Dimensions.height20,
                  ),
                  CustomTextField(
                    isNumber: false,
                    valid: (val) {
                      return VaildationInput(val!, 2, 50, "username");
                    },
                    labelText: "20".tr,
                    hintText: "23".tr,
                    iconData: Icons.person_outline,
                    myController: controller.userName,
                  ),
                  CustomTextField(
                    isNumber: false,
                    valid: (val) {
                      return VaildationInput(val!, 5, 50, "email");
                    },
                    labelText: "18".tr,
                    hintText: "12".tr,
                    iconData: Icons.email_outlined,
                    myController: controller.email,
                  ),
                  CustomTextField(
                    isNumber: true,
                    valid: (val) {
                      return VaildationInput(val!, 8, 20, "phone");
                    },
                    labelText: "21".tr,
                    hintText: "22".tr,
                    iconData: Icons.phone_outlined,
                    myController: controller.phone,
                  ),
                  CustomTextField(
                    obscureText: controller.isshowpassword,
                    onTapIcon: () {
                      controller.showPassword();
                    },
                    isNumber: false,
                    valid: (val) {
                      return VaildationInput(val!, 5, 50, "password");
                    },
                    labelText: "19".tr,
                    hintText: "13".tr,
                    iconData: Icons.lock_outlined,
                    myController: controller.password,
                  ),
                  CustomebuttomAuth(
                    text: "17".tr,
                    onPressed: () {
                      controller.signUp();
                    },
                  ),
                  SizedBox(
                    height: Dimensions.height30,
                  ),
                  TextSigUpOrSignIn(
                      textOne: "25".tr,
                      textTow: "26".tr,
                      onTap: () {
                        controller.goToLogin();
                      }),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
