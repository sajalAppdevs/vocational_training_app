import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../core/theme.dart';

class CompletedCourseCard extends StatelessWidget {
  final Course course;

  const CompletedCourseCard({super.key, required this.course});

  String _formatDate(DateTime date) {
    const months = [
      'জানুয়ারি', 'ফেব্রুয়ারি', 'মার্চ', 'এপ্রিল', 'মে', 'জুন',
      'জুলাই', 'আগস্ট', 'সেপ্টেম্বর', 'অক্টোবর', 'নভেম্বর', 'ডিসেম্বর'
    ];

    String toBengali(int num) {
      const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
      const bengali = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
      String numStr = num.toString();
      for (int i = 0; i < english.length; i++) {
        numStr = numStr.replaceAll(english[i], bengali[i]);
      }
      return numStr;
    }

    return '${toBengali(date.day)} ${months[date.month - 1]}, ${toBengali(date.year)}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.lightGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.verified, color: AppTheme.primaryGreen),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  'সম্পন্ন: ${_formatDate(course.completionDate!)}',
                  style: const TextStyle(color: AppTheme.textGrey, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.file_download_outlined, color: AppTheme.primaryGreen),
          ),
        ],
      ),
    );
  }
}
