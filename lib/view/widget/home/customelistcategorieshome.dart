import 'package:e_commerc_marckt/controller/home_controller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/core/function/translat_database.dart';
import 'package:e_commerc_marckt/data/model/categories_model.dart';
import 'package:e_commerc_marckt/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListCategoriesHome extends GetView<HomeControllerImp> {
  const ListCategoriesHome({super.key});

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

class Categories extends GetView<HomeControllerImp> {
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
        controller.goToItems(
            controller.categories, i!, categoriesModel.categoriesId!);
      },
      child: Column(
        children: [
          Container(
            height: (Dimensions.height30 * 2) + 20,
            width: (Dimensions.width30 * 2) + 30,
            decoration: BoxDecoration(
                color: AppColor.threePrimaryColoer,
                borderRadius: BorderRadius.circular(Dimensions.radius20)),
            child: Image.network(
              "${AppLink.imageCategories}/${categoriesModel.categoriesImage}",
              fit: BoxFit.fill,
            ),
          ),
          Text(
              "${translateDataBase(categoriesModel.categoriesNameAr, categoriesModel.categoriesNameEn)}")
        ],
      ),
    );
  }
}
