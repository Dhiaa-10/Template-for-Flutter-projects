import 'package:get_x/get.dart';
import 'package:template/modules/Setting/views/setting.dart';
import 'package:template/modules/home/home_bindings.dart';
import 'package:template/modules/home/views/home.dart';
import 'package:template/routes/app_routes.dart';

class AppPages {
  AppPages._();
  static const initial = AppRoutes.home;
  static final routes = [
    GetPage(name: AppRoutes.home, page: () => const Home(),binding: HomeBindings()),
    GetPage(name: AppRoutes.setting, page: ()=> const Setting())
  ];
}
