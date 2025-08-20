import 'package:e_commerc_marckt/controller/productdetails_controller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupIiemsList extends GetView<ProductDetailsControllerImp> {
  const SupIiemsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List.generate(
            controller.supItemcol.length,
            (index) => Container(
                  margin: EdgeInsets.only(right: Dimensions.width10),
                  alignment: Alignment.center,
                  padding: EdgeInsets.only(bottom: Dimensions.height10 - 5),
                  height: Dimensions.height30 * 2,
                  width: Dimensions.width30 * 3,
                  decoration: BoxDecoration(
                      color: controller.supItemcol[index]['active'] == "1"
                          ? AppColor.blue
                          : Colors.white,
                      border: Border.all(color: AppColor.blue),
                      borderRadius:
                          BorderRadius.circular(Dimensions.radius15 - 5)),
                  child: Text(
                    controller.supItemcol[index]['name'],
                    style: TextStyle(
                        color: controller.supItemcol[index]['active'] == "1"
                            ? Colors.white
                            : AppColor.blue,
                        fontWeight: FontWeight.bold),
                  ),
                ))
      ],
    );
  }
}
