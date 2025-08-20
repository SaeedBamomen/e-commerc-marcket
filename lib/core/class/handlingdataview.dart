import 'package:e_commerc_marckt/core/class/statusrequest.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:e_commerc_marckt/core/constant/imgaeasset.dart';
import 'package:flutter/cupertino.dart';
import 'package:lottie/lottie.dart';

class HandlingDataView extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;

  const HandlingDataView(
      {super.key, required this.statusRequest, required this.widget});

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
        ? Center(
            child: Lottie.asset(ImageAsset.loading,
                width: Dimensions.width30 * 8, height: Dimensions.height30 * 8))
        : statusRequest == StatusRequest.offlinefailure
            ? Center(
                child: Lottie.asset(ImageAsset.offLine,
                    width: Dimensions.width30 * 8,
                    height: Dimensions.height30 * 8))
            : statusRequest == StatusRequest.serverfailure
                ? Center(
                    child: Lottie.asset(ImageAsset.errorServes,
                        width: Dimensions.width30 * 8,
                        height: Dimensions.height30 * 8))
                : statusRequest == StatusRequest.failure
                    ? Center(
                        child: Lottie.asset(ImageAsset.noData,
                            width: Dimensions.width30 * 8,
                            height: Dimensions.height30 * 8))
                    : widget;
  }
}

//غير الصور الي تشتيهم

class HandlingDataViewRequst extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;

  const HandlingDataViewRequst(
      {super.key, required this.statusRequest, required this.widget});

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
        ? Center(
            child: Lottie.asset(ImageAsset.loading,
                width: Dimensions.width30 * 8, height: Dimensions.height30 * 8))
        : statusRequest == StatusRequest.offlinefailure
            ? Center(
                child: Lottie.asset(ImageAsset.offLine,
                    width: Dimensions.width30 * 8,
                    height: Dimensions.height30 * 8))
            : statusRequest == StatusRequest.serverfailure
                ? Center(
                    child: Lottie.asset(ImageAsset.errorServes,
                        width: Dimensions.width30 * 8,
                        height: Dimensions.height30 * 8))
                : widget;
  }
}
