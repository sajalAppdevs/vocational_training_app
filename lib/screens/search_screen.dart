import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/search_controller.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/recommended_course_card.dart';
import '../core/theme.dart';

class SearchScreen extends GetView<SearchAppController> {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('অনুসন্ধান'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              hintText: 'খুঁজুন...',
              prefixIcon: Icons.search,
              controller: controller.searchTextController,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('সাম্প্রতিক অনুসন্ধান', style: Theme.of(context).textTheme.titleLarge),
                TextButton(
                  onPressed: () {},
                  child: const Text('সব মুছুন', style: TextStyle(color: AppTheme.primaryGreen)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Obx(() => Wrap(
              spacing: 8,
              runSpacing: 8,
              children: controller.recentSearches.map((search) {
                return Chip(
                  label: Text(search),
                  deleteIcon: const Icon(Icons.close, size: 16),
                  onDeleted: () {},
                  backgroundColor: AppTheme.background,
                  side: BorderSide(color: Colors.grey.shade300),
                );
              }).toList(),
            )),
            const SizedBox(height: 24),
            Text('আপনার জন্য প্রস্তাবিত', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Obx(() => Column(
              children: controller.recommendedCourses.map((course) {
                return RecommendedCourseCard(course: course);
              }).toList(),
            )),
          ],
        ),
      ),
    );
  }
}
