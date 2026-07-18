import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:get_x/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:template/modules/home/controllers/home_controller.dart';

class Setting extends GetView<HomeController> {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color.fromARGB(252, 252, 252, 252),
      body: SafeArea(
        child: Column(
          children: [
            Card(
              color: Colors.white,
              margin: EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                    child: Text(
                      "DarkMode".tr,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                    child: Obx(
                      () => Switch(
                        activeColor: Colors.white,
                        activeTrackColor: Colors.deepOrange,
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: Colors.grey,
                        focusColor: Colors.white,
                        hoverColor: Colors.white,
                        value: controller.status.value,
                        onChanged: (value) {
                          controller.toggleTheme();
                          controller.toggle();
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
