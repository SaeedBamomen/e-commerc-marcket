import 'package:e_commerc_marckt/controller/homescreen_controller.dart';
import 'package:e_commerc_marckt/view/widget/home/customebottenappbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CostomeButtomAppBarHome extends StatelessWidget {
  const CostomeButtomAppBarHome({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeScreenControllerImp>(
        builder: ((controller) => BottomAppBar(
            shape: CircularNotchedRectangle(),
            notchMargin: 10,
            child: Row(
              children: [
                ...List.generate(controller.listPage.length + 1, ((index) {
                  int i = index > 2 ? index - 1 : index;
                  return index == 2
                      ? Spacer()
                      : CustomeButtonAppBar(
                          text: controller.bottAppBar[i]['title'],
                          iconData: controller.bottAppBar[i]['icon'],
                          onPressed: () {
                            controller.changePage(i);
                          },
                          active: controller.carrntPage == i ? true : false,
                        );
                }))
                // Row(
                //   children: [
                // CustomeButtonAppBar(
                //   text: "Home",
                //   iconData: Icons.home,
                //   onPressed: () {
                //     controller.changePage(0);
                //   },
                //   active: controller.carrntPage == 0 ? true : false,
                // ),
                //     CustomeButtonAppBar(
                //       text: "Settings",
                //       iconData: Icons.settings,
                //       onPressed: () {
                //         controller.changePage(1);
                //       },
                //       active: controller.carrntPage == 1 ? true : false,
                //     ),
                //   ],
                // ),
                // Spacer(),
                // Row(
                //   children: [
                //     CustomeButtonAppBar(
                //       text: "Piroflie",
                //       iconData: Icons.home_outlined,
                //       onPressed: () {
                //         controller.changePage(2);
                //       },
                //       active: controller.carrntPage == 2 ? true : false,
                //     ),
                //     CustomeButtonAppBar(
                //       text: "Saeed",
                //       iconData: Icons.home_outlined,
                //       onPressed: () {
                //         controller.changePage(3);
                //       },
                //       active: controller.carrntPage == 3 ? true : false,
                //     ),
                //   ],
                // )
              ],
            ))));
  }
}
