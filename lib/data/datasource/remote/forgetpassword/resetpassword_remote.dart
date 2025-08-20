import 'package:e_commerc_marckt/core/class/crud.dart';
import 'package:e_commerc_marckt/linkapi.dart';

class ResetPasswordData {
  Crud crud;
  ResetPasswordData(this.crud);
  postData(String email, String password) async {
    var responst = await crud.postData(AppLink.resetPassword, {
      "email": email,
      "password": password,
    });
    return responst.fold((l) => l, (r) => r);
  }
}
