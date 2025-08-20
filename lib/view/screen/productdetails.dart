import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerc_marckt/controller/productdetails_controller.dart';
import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/linkapi.dart';
import 'package:e_commerc_marckt/view/widget/productdetails/priceandcount.dart';
import 'package:e_commerc_marckt/view/widget/productdetails/supitemlist.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    ProductDetailsControllerImp controller =
        Get.put(ProductDetailsControllerImp());
    return Scaffold(
        bottomNavigationBar: Container(
          margin: EdgeInsets.symmetric(
              vertical: Dimensions.width10, horizontal: Dimensions.height10),
          height: Dimensions.height30 + 10,
          child: MaterialButton(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Dimensions.radius20 - 10)),
            color: AppColor.secnPrimaryColoer,
            onPressed: () {},
            child: const Text(
              "Add To Cart",
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        body: ListView(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: Dimensions.height30 * 6,
                  decoration: BoxDecoration(
                      color: AppColor.secnPrimaryColoer,
                      borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(Dimensions.radius20))),
                ),
                Positioned(
                  right: Get.width / 8,
                  left: Get.width / 8,
                  top: Dimensions.height30,
                  child: Hero(
                    tag: "${controller.itemsModel.itemsId}",
                    child: CachedNetworkImage(
                      imageUrl:
                          "${AppLink.imageItems}/${controller.itemsModel.itemsImage!}",
                      height: Dimensions.height30 * 8,
                      fit: BoxFit.fill,
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: Dimensions.height20 * 5,
            ),
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${controller.itemsModel.itemsNameEn}",
                      style: Theme.of(context).textTheme.headline1,
                    ),
                    SizedBox(
                      height: Dimensions.height10,
                    ),
                    PriceAndCountItem(
                      onAdd: () {},
                      onRemove: () {},
                      count: "2",
                      price: "20.0",
                    ),
                    SizedBox(
                      height: Dimensions.height10,
                    ),
                    Text(
                      "${controller.itemsModel.itemsDescEn}",
                      style: Theme.of(context).textTheme.bodyText1,
                    ),
                    SizedBox(
                      height: Dimensions.height10,
                    ),
                    Text(
                      "Colers",
                      style: Theme.of(context).textTheme.headline1,
                    ),
                    SizedBox(
                      height: Dimensions.height10,
                    ),
                    const SupIiemsList()
                  ]),
            )
          ],
        ));
  }
}
