import 'package:e_commerc_marckt/core/constant/name_routes.dart';
import 'package:get/get.dart';

abstract class SuccesseResetController extends GetxController {
  goToLigInPage();
}

class SuccesseResetControllerImp extends SuccesseResetController {
  @override
  goToLigInPage() {
    Get.offAllNamed(AppRoutesName.login);
  }
}
