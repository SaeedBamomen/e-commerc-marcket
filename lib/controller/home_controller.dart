import 'package:e_commerc_marckt/core/class/statusrequest.dart';
import 'package:e_commerc_marckt/core/constant/name_routes.dart';
import 'package:e_commerc_marckt/core/function/handlingdata_controle.dart';
import 'package:e_commerc_marckt/core/services/services.dart';
import 'package:e_commerc_marckt/data/datasource/remote/home_data.dart';
import 'package:get/get.dart';

abstract class HomeController extends GetxController {
  initialData();
  getData();
  goToItems(List categories, int selectedCat, String categoriesId);
}

class HomeControllerImp extends HomeController {
  MySrvices mySrvices = Get.find();

  HomeData homeData = HomeData(Get.find());

  List categories = [];
  List items = [];
  StatusRequest statusRequest = StatusRequest.none;

  String? username;
  String? id;
  String? lang;

  @override
  initialData() {
    username = mySrvices.sharedPreference.getString("username");
    id = mySrvices.sharedPreference.getString("id");
    lang = mySrvices.sharedPreference.getString("lang");
  }

  @override
  void onInit() {
    getData();
    initialData();
    super.onInit();
  }

  @override
  getData() async {
    statusRequest = StatusRequest.loading;
    var response = await homeData.getData();
    print("======================================$response");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        categories.addAll(response['categories']);
        items.addAll(response['items']);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  goToItems(categories, selectedCat, categoriesId) {
    Get.toNamed(AppRoutesName.itemsPage, arguments: {
      "categories": categories,
      "selectedcat": selectedCat,
      "catId": categoriesId
    });
  }
}
