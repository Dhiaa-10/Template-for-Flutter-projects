import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:template/core/localization/locale.dart';
import 'package:template/core/services/database_services.dart';
import 'package:template/core/services/setting_services.dart';
import 'package:template/core/utils/theme/themes.dart';
import 'package:template/modules/home/views/home.dart';
import 'package:template/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(() async => await DatabaseServices().db);
  await initalServices();
  runApp(const MyApp());
}

Future initalServices() async {
  SettingServices services = SettingServices();
  await services.init();
  Get.put(services);
  // await Get.putAsync(() => SettingServices().init());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      locale: Get.deviceLocale,
      translations: Local(),
      title: 'Note',
      home: const Home(),
      theme: Themes.lightTheme,
    );
  }
}
