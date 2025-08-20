import 'package:e_commerc_marckt/core/constant/appcolor.dart';
import 'package:e_commerc_marckt/core/constant/dimensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ListView(children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              height: Get.width / 3,
              color: AppColor.primaryColoer,
            ),
            Positioned(
              top: Get.width / 3.9,
              child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(Dimensions.radius20 * 5)),
                child: CircleAvatar(
                  radius: Dimensions.radius20 * 2,
                  backgroundColor: Colors.grey[100],
                  backgroundImage: AssetImage("assets/image/Saeed.jpg"),
                ),
              ),
            )
          ],
        ),
        SizedBox(
          height: Dimensions.height20 * 5,
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: Dimensions.width10),
          child: Card(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              ListTile(
                onTap: () {},
                trailing: Icon(Icons.notifications_active_outlined),
                title: Text("Dpsable Notifications"),
              ),
              ListTile(
                onTap: () {},
                trailing: Icon(Icons.location_on_outlined),
                title: Text("Address"),
              ),
              ListTile(
                onTap: () {},
                trailing: Icon(Icons.help_outline_rounded),
                title: Text("About Us"),
              ),
              ListTile(
                onTap: () {},
                trailing: Icon(Icons.phone_callback_outlined),
                title: Text("Contact Us"),
              ),
              ListTile(
                onTap: () {},
                trailing: Icon(Icons.exit_to_app),
                title: Text("Logout"),
              ),
            ]),
          ),
        )
      ]),
    );
  }
}
