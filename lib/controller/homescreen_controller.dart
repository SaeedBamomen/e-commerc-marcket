import 'package:e_commerc_marckt/view/screen/homepage.dart';
import 'package:e_commerc_marckt/view/screen/settings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class HomeScreenController extends GetxController {
  changePage(int carrntPage);
}

class HomeScreenControllerImp extends HomeScreenController {
  int carrntPage = 0;
  List<Widget> listPage = [
    HomePage(),
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [Center(child: Text("data"))],
    ),
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [Center(child: Text("Saeed"))],
    ),
    const Settings(),
  ];

  List bottAppBar = [
    {"title": "Home", "icon": Icons.home},
    {"title": "Profile", "icon": Icons.person},
    {"title": "Fevrete", "icon": Icons.favorite},
    {"title": "Settinge", "icon": Icons.settings},
  ];
  @override
  changePage(int index) {
    carrntPage = index;
    update();
  }
}
