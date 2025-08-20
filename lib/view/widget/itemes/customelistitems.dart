import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerc_marckt/controller/itemscontroller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/core/function/translat_database.dart';
import 'package:e_commerc_marckt/data/model/items_model.dart';
import 'package:e_commerc_marckt/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomeListItems extends GetView<ItemsControllerImp> {
  final ItemsModel itemsModel;
  final bool active;
  const CustomeListItems({
    super.key,
    required this.itemsModel,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.goToProductDetailsPage(itemsModel);
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Hero(
                tag: "${itemsModel.itemsId}",
                child: CachedNetworkImage(
                  imageUrl: AppLink.imageItems + "/" + itemsModel.itemsImage!,
                  height: Dimensions.height20 * 5,
                  fit: BoxFit.fill,
                ),
              ),
              Text(
                translateDataBase(
                    itemsModel.itemsNameAr!, itemsModel.itemsNameEn!),
                style: TextStyle(
                    color: AppColor.black, fontSize: Dimensions.font16),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Rating 3.5",
                    textAlign: TextAlign.center,
                  ),
                  Container(
                    alignment: Alignment.bottomCenter,
                    height: Dimensions.height20 + 2,
                    child: Row(
                      children: [
                        ...List.generate(
                            5,
                            ((index) => Icon(
                                  Icons.star,
                                  size: 15,
                                )))
                      ],
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${itemsModel.itemsPrice!} \$",
                    style: TextStyle(
                        color: AppColor.secnPrimaryColoer,
                        fontSize: Dimensions.font16),
                  ),
                  IconButton(
                      onPressed: () {},
                      icon: Icon(
                        active
                            ? Icons.favorite
                            : Icons.favorite_border_outlined,
                        color: AppColor.secnPrimaryColoer,
                      ))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
