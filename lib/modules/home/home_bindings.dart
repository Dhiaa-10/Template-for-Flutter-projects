import 'package:get_x/get.dart';
import 'package:template/modules/home/controllers/home_controller.dart';

class HomeBindings extends Binding {
  @override
  List<Bind> dependencies() {
    return [Bind.put<HomeController>(HomeController())];
  }
}
