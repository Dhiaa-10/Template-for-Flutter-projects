import 'package:get_x/get.dart';
import 'package:template/core/utils/theme/themes.dart';

class HomeController extends GetxController {
  RxBool status = false.obs;
  void toggle() => status.value = status.value ? false : true;
  bool switchChange() {
    status.value = false;
    return status.value;
  }

  toggleTheme() {
    if (Get.isDarkMode) {
      return Get.changeTheme(Themes.lightTheme);
    } else {
      return Get.changeTheme(Themes.darkTheme);
    }
  }
}
