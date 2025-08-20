import 'package:e_commerc_marckt/controller/home_controller.dart';
import 'package:e_commerc_marckt/controller/itemscontroller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/core/function/translat_database.dart';
import 'package:e_commerc_marckt/data/model/categories_model.dart';
import 'package:e_commerc_marckt/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListCategoriesItems extends GetView<ItemsControllerImp> {
  const ListCategoriesItems({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: (Dimensions.height45 * 2) + 10,
      child: ListView.separated(
          separatorBuilder: (context, index) => SizedBox(
                width: Dimensions.width10,
              ),
          itemCount: controller.categories.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return Categories(
              i: index,
              categoriesModel:
                  CategoriesModel.fromJson(controller.categories[index]),
            );
          }),
    );
  }
}

class Categories extends GetView<ItemsControllerImp> {
  final int? i;
  final CategoriesModel categoriesModel;
  const Categories({
    super.key,
    required this.categoriesModel,
    required this.i,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        //controller.goToItems(controller.categories, i!);
        controller.changeCat(i!, categoriesModel.categoriesId!);
      },
      child: Column(
        children: [
          GetBuilder<ItemsControllerImp>(
              builder: ((controller) => Container(
                    padding: EdgeInsets.only(
                        right: Dimensions.width10,
                        left: Dimensions.width10,
                        bottom: Dimensions.height10 - 5),
                    decoration: controller.selectedCat == i
                        ? BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                  width: Dimensions.width10 - 7,
                                  color: AppColor.secnPrimaryColoer),
                            ),
                          )
                        : null,
                    child: Text(
                      "${translateDataBase(categoriesModel.categoriesNameAr, categoriesModel.categoriesNameEn)}",
                      style: TextStyle(
                          fontSize: Dimensions.font20, color: AppColor.black),
                    ),
                  )))
        ],
      ),
    );
  }
}
