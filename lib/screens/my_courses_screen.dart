import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/my_courses_controller.dart';
import '../widgets/ongoing_course_card.dart';
import '../widgets/completed_course_card.dart';
import '../widgets/small_course_card.dart';
import '../core/theme.dart';

class MyCoursesScreen extends GetView<MyCoursesController> {
  const MyCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('বৃত্তিমূলক শিক্ষা'),
        actions: [
          const CircleAvatar(
            radius: 16,
            backgroundImage: NetworkImage('https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&q=80&w=150&h=150'),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('আমার কোর্স', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 4),
            const Text('আপনার শেখার অগ্রগতির ট্র্যাকিং', style: TextStyle(color: AppTheme.textGrey)),
            const SizedBox(height: 24),
            Row(
              children: [
                Container(width: 4, height: 20, color: AppTheme.primaryGreen),
                const SizedBox(width: 8),
                Text('চলমান', style: Theme.of(context).textTheme.titleLarge),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.lightGreen,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${controller.ongoingCourses.length}টি কোর্স',
                    style: const TextStyle(color: AppTheme.primaryGreen, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Obx(() => Column(
              children: controller.ongoingCourses.map((course) {
                return OngoingCourseCard(course: course);
              }).toList(),
            )),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(width: 4, height: 20, color: AppTheme.primaryGreen),
                const SizedBox(width: 8),
                Text('সম্পন্ন', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: 16),
            Obx(() => Column(
              children: controller.completedCourses.map((course) {
                return CompletedCourseCard(course: course);
              }).toList(),
            )),
            const SizedBox(height: 24),
            Text('আপনার জন্য প্রস্তাবিত', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: Obx(() => ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.recommendedCourses.length,
                itemBuilder: (context, index) {
                  return SmallCourseCard(course: controller.recommendedCourses[index]);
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
