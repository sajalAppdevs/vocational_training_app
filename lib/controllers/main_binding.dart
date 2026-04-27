import 'package:get/get.dart';
import 'home_controller.dart';
import 'main_controller.dart';
import 'my_courses_controller.dart';
import 'profile_controller.dart';
import 'search_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<SearchAppController>(() => SearchAppController());
    Get.lazyPut<MyCoursesController>(() => MyCoursesController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
