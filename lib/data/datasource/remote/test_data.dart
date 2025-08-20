import 'package:e_commerc_marckt/core/class/crud.dart';
import 'package:e_commerc_marckt/linkapi.dart';

class TestData {
  Crud crud;
  TestData(this.crud);
  getData() async {
    var responst = await crud.postData(AppLink.test, {});
    return responst.fold((l) => l, (r) => r);
  }
}
