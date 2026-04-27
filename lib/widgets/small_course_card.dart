import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../core/theme.dart';

class SmallCourseCard extends StatelessWidget {
  final Course course;

  const SmallCourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            course.imageUrl,
            height: 100,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (course.moduleInfo != null)
                  Text(
                    course.moduleInfo!,
                    style: const TextStyle(color: AppTheme.primaryGreen, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                const SizedBox(height: 4),
                Text(
                  course.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  course.subtitle,
                  style: const TextStyle(color: AppTheme.textGrey, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
