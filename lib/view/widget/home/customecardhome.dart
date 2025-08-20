import 'package:e_commerc_marckt/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:get/get.dart';

class CustomeCardHome extends GetView<HomeControllerImp> {
  final String textTitle;
  final String textSubTitle;
  const CustomeCardHome(
      {super.key, required this.textTitle, required this.textSubTitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: Dimensions.height15),
      child: Stack(children: [
        Container(
          alignment: Alignment.center,
          height: Dimensions.height30 * 5,
          decoration: BoxDecoration(
              color: AppColor.primaryColoer,
              borderRadius: BorderRadius.circular(Dimensions.radius20)),
          child: ListTile(
            title: Text(
              textTitle,
              style:
                  TextStyle(color: Colors.white, fontSize: Dimensions.font20),
            ),
            subtitle: Text(
              textSubTitle,
              style:
                  TextStyle(color: Colors.white, fontSize: Dimensions.font26),
            ),
          ),
        ),
        Positioned(
          top: -20,
          right: controller.lang == "en" ? -20 : null,
          left: controller.lang == "ar" ? -20 : null,
          child: Container(
            height: (Dimensions.height45 * 4) - 20,
            width: (Dimensions.width45 * 4) - 20,
            decoration: BoxDecoration(
                color: AppColor.secnPrimaryColoer,
                borderRadius: BorderRadius.circular(Dimensions.radius30 + 130)),
          ),
        )
      ]),
    );
  }
}
