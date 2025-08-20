import 'package:e_commerc_marckt/data/model/items_model.dart';
import 'package:get/get.dart';

abstract class ProductDetailsController extends GetxController {}

class ProductDetailsControllerImp extends ProductDetailsController {
  late ItemsModel itemsModel;
  intialData() {
    itemsModel = Get.arguments['itemsmodel'];
  }

  List supItemcol = [
    {
      "name": "Red",
      "id": 1,
      "actve": "0",
    },
    {
      "name": "Green",
      "id": 2,
      "actve": "0",
    },
    {
      "name": "Black",
      "id": 3,
      "actve": "1",
    }
  ];

  @override
  void onInit() {
    intialData();
    super.onInit();
  }
}
