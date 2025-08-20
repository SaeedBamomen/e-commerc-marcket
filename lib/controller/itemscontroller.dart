import 'package:e_commerc_marckt/core/class/statusrequest.dart';
import 'package:e_commerc_marckt/core/function/handlingdata_controle.dart';
import 'package:e_commerc_marckt/data/datasource/remote/items_data.dart';
import 'package:e_commerc_marckt/data/model/items_model.dart';
import 'package:get/get.dart';

abstract class ItemsController extends GetxController {
  initialData();
  changeCat(int val, String catval);
  getItems(String categoriesId);
  goToProductDetailsPage(ItemsModel itemsModel);
}

class ItemsControllerImp extends ItemsController {
  ItemsData itemsData = ItemsData(Get.find());
  List categories = [];
  int? selectedCat;
  String? catId;
  List data = [];
  late StatusRequest statusRequest;

  @override
  void onInit() {
    initialData();
    super.onInit();
  }

  @override
  initialData() {
    categories = Get.arguments['categories'];
    selectedCat = Get.arguments['selectedcat'];
    catId = Get.arguments['catId'];
    getItems(catId!);
  }

  @override
  changeCat(val, catval) {
    selectedCat = val;
    catId = catval;
    getItems(catId!);
    update();
  }

  @override
  getItems(categoriesId) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    var response = await itemsData.getData(categoriesId);
    print("======================================$response");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  goToProductDetailsPage(itemsModel) {
    Get.toNamed("productdetails", arguments: {"itemsmodel": itemsModel});
  }
}
