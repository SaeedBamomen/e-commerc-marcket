import 'package:e_commerc_marckt/core/constant/name_routes.dart';
import 'package:get/get.dart';

abstract class SuccesseSignUpController extends GetxController {
  goToLigInPage();
}

class SuccesseSignUpControllerImp extends SuccesseSignUpController {
  @override
  goToLigInPage() {
    Get.offAllNamed(AppRoutesName.login);
  }
}
