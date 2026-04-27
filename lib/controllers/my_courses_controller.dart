import 'package:get/get.dart';
import '../core/dummy_data.dart';

class MyCoursesController extends GetxController {
  final ongoingCourses = DummyData.ongoingCourses.obs;
  final completedCourses = DummyData.completedCourses.obs;
  final recommendedCourses = DummyData.myCoursesRecommended.obs;
}
