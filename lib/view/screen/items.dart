import 'package:e_commerc_marckt/controller/itemscontroller.dart';
import 'package:e_commerc_marckt/core/class/handlingdataview.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/data/model/items_model.dart';
import 'package:e_commerc_marckt/view/widget/customeappbar.dart';
import 'package:e_commerc_marckt/view/widget/itemes/customelistitems.dart';
import 'package:e_commerc_marckt/view/widget/itemes/listcategoriesitems.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ItemsPage extends StatelessWidget {
  const ItemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ItemsControllerImp());
    return Scaffold(
        body: Container(
      margin: EdgeInsets.all(Dimensions.width15),
      child: ListView(children: [
        CustomeAppBar(
          titleAppBar: "Find Prodect",
          onPressedIcon: () {},
          onPressedSearch: () {},
        ),
        SizedBox(
          height: Dimensions.height20,
        ),
        const ListCategoriesItems(),
        GetBuilder<ItemsControllerImp>(
            builder: (controller) => HandlingDataView(
                statusRequest: controller.statusRequest,
                widget: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.data.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, childAspectRatio: 0.7),
                    itemBuilder: ((BuildContext context, index) {
                      return CustomeListItems(
                        active: true,
                        itemsModel: ItemsModel.fromJson(controller.data[index]),
                      );
                    }))))
      ]),
    ));
  }
}
