import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/category_icon_btn.dart';
import '../widgets/course_card.dart';
import '../widgets/success_story_card.dart';
import '../core/theme.dart';
import 'course_details_bottom_sheet.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  void _showCourseDetails(BuildContext context, String courseId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const CourseDetailsBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.build_circle, color: AppTheme.primaryGreen, size: 28),
            const SizedBox(width: 8),
            Text('বৃত্তিমূলক শিক্ষা', style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
          const CircleAvatar(
            radius: 16,
            backgroundColor: AppTheme.primaryGreen,
            child: Icon(Icons.person, color: AppTheme.white, size: 20),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomTextField(
              hintText: 'প্রশিক্ষণ খুঁজুন',
              prefixIcon: Icons.search,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppTheme.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  const Icon(Icons.location_on_outlined, color: AppTheme.primaryGreen),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: 'ঢাকা',
                        isDense: true,
                        icon: const Icon(Icons.keyboard_arrow_down, color: AppTheme.textGrey),
                        items: ['ঢাকা', 'চট্টগ্রাম', 'সিলেট'].map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value, style: const TextStyle(color: AppTheme.textDark)),
                          );
                        }).toList(),
                        onChanged: (_) {},
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('বিভাগসমূহ', style: Theme.of(context).textTheme.titleLarge),
                TextButton(
                  onPressed: () {},
                  child: const Text('সব দেখুন', style: TextStyle(color: AppTheme.primaryGreen)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: controller.categories.map((category) {
                return CategoryIconBtn(
                  category: category,
                  onTap: () {},
                );
              }).toList(),
            )),
            const SizedBox(height: 24),
            Text('জনপ্রিয় প্রশিক্ষণ', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Obx(() => Column(
              children: controller.popularCourses.map((course) {
                return CourseCard(
                  course: course,
                  onTap: () => _showCourseDetails(context, course.id),
                );
              }).toList(),
            )),
            const SizedBox(height: 8),
            Text('সাফল্যের গল্প', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            SizedBox(
              height: 160,
              child: Obx(() => ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.successStories.length,
                itemBuilder: (context, index) {
                  return SuccessStoryCard(story: controller.successStories[index]);
                },
              )),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
