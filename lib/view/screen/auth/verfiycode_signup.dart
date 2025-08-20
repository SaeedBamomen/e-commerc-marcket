import 'package:e_commerc_marckt/controller/auth/verfiycodesignup_controller.dart';
import 'package:e_commerc_marckt/core/class/handlingdataview.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/view/widget/auth/custometextbody.dart';
import 'package:e_commerc_marckt/view/widget/auth/custometexttitle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';

class VerfiyCodeSignUp extends StatelessWidget {
  const VerfiyCodeSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(VerfiyCodeSignUpControllerImp());
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.backgroundColor,
        elevation: 0.0,
        title: Text(
          "40".tr,
          style: Theme.of(context).textTheme.headline1!.copyWith(
                color: AppColor.grey,
              ),
        ),
      ),
      body: GetBuilder<VerfiyCodeSignUpControllerImp>(
        builder: (controller) => HandlingDataViewRequst(
          statusRequest: controller.statusRequest,
          widget: Container(
            padding: EdgeInsets.symmetric(
                vertical: Dimensions.height20, horizontal: Dimensions.width30),
            child: ListView(children: [
              CustomeTextTitle(
                textTitle: "30".tr,
              ),
              SizedBox(
                height: Dimensions.height10,
              ),
              CustomeTextBody(
                textBody: "41".tr,
              ),
              SizedBox(
                height: Dimensions.height20,
              ),
              OtpTextField(
                fieldWidth: Dimensions.width30 + 20,
                borderRadius: BorderRadius.circular(Dimensions.radius20),
                numberOfFields: 5,
                borderColor: const Color(0xffF2786D),
                cursorColor: AppColor.primaryColoer,

                //set to true to show as box or false to show as dash
                showFieldAsBox: true,
                //runs when a code is typed in
                onCodeChanged: (String code) {
                  //handle validation or checks here
                },
                //runs when every textfield is filled
                onSubmit: (String verificationCode) {
                  controller.goToSuccessSignUp(verificationCode);
                }, // end onSubmit
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
