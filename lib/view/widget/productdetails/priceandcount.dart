import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';

class PriceAndCountItem extends StatelessWidget {
  final void Function()? onAdd;
  final void Function()? onRemove;
  final String count;
  final String price;

  const PriceAndCountItem(
      {super.key,
      required this.onAdd,
      required this.onRemove,
      required this.count,
      required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Row(
          children: [
            IconButton(onPressed: onAdd, icon: const Icon(Icons.add)),
            Container(
              alignment: Alignment.center,
              width: Dimensions.width45 + 5,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radius15),
                border: Border.all(
                  color: AppColor.black,
                ),
              ),
              child: Text(
                count,
                style: TextStyle(fontSize: Dimensions.font20),
              ),
            ),
            IconButton(onPressed: onRemove, icon: const Icon(Icons.remove))
          ],
        ),
        const Spacer(),
        Text(
          "$price\$",
          style: TextStyle(
              fontSize: Dimensions.font26 + 4, color: AppColor.primaryColoer),
        )
      ],
    );
  }
}
