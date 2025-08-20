import 'package:e_commerc_marckt/controller/home_controller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/core/function/translat_database.dart';
import 'package:e_commerc_marckt/data/model/items_model.dart';
import 'package:e_commerc_marckt/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListItemsHome extends GetView<HomeControllerImp> {
  const ListItemsHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Dimensions.height20 * 7,
      child: ListView.builder(
        itemCount: controller.items.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Items(
              itemsModel: ItemsModel.fromJson(controller.items[index]));
        },
      ),
    );
  }
}

class Items extends StatelessWidget {
  final ItemsModel itemsModel;
  const Items({super.key, required this.itemsModel});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.symmetric(
              horizontal: Dimensions.width20, vertical: Dimensions.height10),
          margin: EdgeInsets.symmetric(
            horizontal: Dimensions.width10,
          ),
          child: Image.network(
            "${AppLink.imageItems}/${itemsModel.itemsImage}",
            height: Dimensions.height20 * 5,
            width: Dimensions.width30 * 5,
            fit: BoxFit.fill,
          ),
        ),
        Container(
          decoration: BoxDecoration(
              color: AppColor.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(Dimensions.radius20)),
          height: Dimensions.height20 * 6,
          width: Dimensions.width20 * 10,
        ),
        Positioned(
            left: Dimensions.width10,
            ///////////////////////////////////////////////
            child: Text(
                "${translateDataBase(itemsModel.itemsNameAr, itemsModel.itemsNameEn)}",
                style: TextStyle(
                    fontSize: Dimensions.font16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)))
      ],
    );
  }
}
