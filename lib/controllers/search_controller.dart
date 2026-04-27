import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../core/dummy_data.dart';

class SearchAppController extends GetxController {
  final searchTextController = TextEditingController();
  final recentSearches = DummyData.recentSearches.obs;
  final recommendedCourses = DummyData.recommendedCourses.obs;

  @override
  void onClose() {
    searchTextController.dispose();
    super.onClose();
  }
}
