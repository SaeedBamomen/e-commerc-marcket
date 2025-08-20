import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/material.dart';

class CustomeAppBar extends StatelessWidget {
  final String titleAppBar;
  final void Function()? onPressedIcon;
  final void Function()? onPressedSearch;
  const CustomeAppBar(
      {super.key,
      required this.titleAppBar,
      this.onPressedIcon,
      this.onPressedSearch});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.height10),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              decoration: InputDecoration(
                  prefixIcon: IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: onPressedSearch,
                  ),
                  hintText: titleAppBar,
                  hintStyle: TextStyle(fontSize: Dimensions.font20 - 2),
                  border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(Dimensions.radius20)),
                  filled: true,
                  fillColor: Colors.grey[200]),
            ),
          ),
          SizedBox(
            width: Dimensions.width10,
          ),
          Container(
            decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(Dimensions.radius20)),
            width: Dimensions.width30 * 2,
            padding: EdgeInsets.symmetric(vertical: Dimensions.width10 - 2),
            child: IconButton(
                onPressed: onPressedIcon,
                icon: Icon(
                  Icons.notifications_active_outlined,
                  size: 30,
                  color: Colors.grey[600],
                )),
          ),
        ],
      ),
    );
  }
}
