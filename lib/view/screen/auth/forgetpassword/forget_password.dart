import 'package:e_commerc_marckt/controller/forgetpassword/forgetpassword_controller.dart';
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

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ForgetPasswordControllerImp());
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundColor,
        elevation: 0.0,
        title: Text(
          "14".tr,
          style: Theme.of(context).textTheme.headline1!.copyWith(
                color: AppColor.grey,
              ),
        ),
      ),
      body: GetBuilder<ForgetPasswordControllerImp>(
        builder: (controller) => HandlingDataViewRequst(
          statusRequest: controller.statusRequest,
          widget: Container(
            padding: EdgeInsets.symmetric(
                vertical: Dimensions.height20, horizontal: Dimensions.width30),
            child: Form(
              key: controller.formstate,
              child: ListView(children: [
                CustomeTextTitle(
                  textTitle: "27".tr,
                ),
                SizedBox(
                  height: Dimensions.height10,
                ),
                CustomeTextBody(
                  textBody: "29".tr,
                ),
                SizedBox(
                  height: Dimensions.height20,
                ),
                CustomTextField(
                  isNumber: false,
                  valid: (val) {
                    return VaildationInput(val!, 5, 30, "email");
                  },
                  labelText: "18".tr,
                  hintText: "12".tr,
                  iconData: Icons.email_outlined,
                  myController: controller.email,
                ),
                CustomebuttomAuth(
                  text: "30".tr,
                  onPressed: () {
                    controller.checkEmail();
                  },
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
