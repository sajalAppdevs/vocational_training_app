import 'package:get/get.dart';
import '../core/dummy_data.dart';

class HomeController extends GetxController {
  final categories = DummyData.categories.obs;
  final popularCourses = DummyData.popularCourses.obs;
  final successStories = DummyData.successStories.obs;
}
