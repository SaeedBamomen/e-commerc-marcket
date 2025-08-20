import 'package:e_commerc_marckt/controller/home_controller.dart';
import 'package:e_commerc_marckt/core/class/handlingdataview.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/view/widget/home/customecardhome.dart';
import 'package:e_commerc_marckt/view/widget/customeappbar.dart';
import 'package:e_commerc_marckt/view/widget/home/customelistcategorieshome.dart';
import 'package:e_commerc_marckt/view/widget/home/customelistitemshome.dart';
import 'package:e_commerc_marckt/view/widget/home/custometitlehome.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeControllerImp());
    return GetBuilder<HomeControllerImp>(
      builder: (controller) => HandlingDataView(
        statusRequest: controller.statusRequest,
        widget: Container(
          margin: EdgeInsets.symmetric(
            horizontal: Dimensions.width15,
          ),
          child: ListView(
            children: [
              CustomeAppBar(
                titleAppBar: "Find Prodect",
                onPressedIcon: () {},
                onPressedSearch: () {},
              ),
              const CustomeCardHome(
                textTitle: "A summer prodect",
                textSubTitle: "DisCuont 20%",
              ),
              const CustomeTitleHome(
                textTitle: "Categories",
              ),
              const ListCategoriesHome(),
              const CustomeTitleHome(
                textTitle: "Product For You",
              ),
              const ListItemsHome(),
              const CustomeTitleHome(
                textTitle: "Offer",
              ),
              const ListItemsHome(),
            ],
          ),
        ),
      ),
    );
  }
}
