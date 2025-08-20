import 'package:e_commerc_marckt/core/class/crud.dart';
import 'package:e_commerc_marckt/linkapi.dart';

class HomeData {
  Crud crud;
  HomeData(this.crud);
  getData() async {
    var responst = await crud.postData(AppLink.homePage, {});
    return responst.fold((l) => l, (r) => r);
  }
}
