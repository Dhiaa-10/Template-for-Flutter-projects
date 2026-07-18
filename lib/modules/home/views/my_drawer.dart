import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:template/modules/home/controllers/home_controller.dart';
import 'package:template/modules/home/widgets/drawer_options.dart';

class MyDrawer extends GetView<HomeController> {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: Icon(Icons.settings, color: Colors.grey),
                onPressed: () {
                  // controller.changeTheme();
                  Get.toNamed("setting");
                },
              ),
            ],
          ),
          DrawerOptions(
            name: "Allnotes".tr,
            icon: Icons.menu_book_rounded,
            num: "0",
          ),
          DrawerOptions(name: "Sharednotes".tr, icon: Icons.person_2_outlined),
          DrawerOptions(name: "Trash".tr, icon: Icons.delete_outline_rounded),
          // Container(height: 1, width: double.infinity, color: Colors.grey),
          Divider(color: Colors.grey, thickness: 1, height: 20),
          DrawerOptions(
            name: "Folders".tr,
            icon: Icons.folder_outlined,
            num: "0",
          ),
        ],
      ),
    );
  }
}
