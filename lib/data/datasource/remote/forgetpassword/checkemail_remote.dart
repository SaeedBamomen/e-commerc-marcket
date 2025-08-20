import 'package:e_commerc_marckt/core/class/crud.dart';
import 'package:e_commerc_marckt/linkapi.dart';

class CheckEmailData {
  Crud crud;
  CheckEmailData(this.crud);
  postData(String email) async {
    var responst = await crud.postData(AppLink.checkEmail, {
      "email": email,
    });
    return responst.fold((l) => l, (r) => r);
  }
}
