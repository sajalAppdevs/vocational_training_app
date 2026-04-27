class Course {
  final String id;
  final String title;
  final String subtitle;
  final String duration;
  final String price;
  final String imageUrl;
  final bool isNew;
  final bool isPopular;
  final String? instructorName;
  final String? instructorImage;
  final String? instructorExperience;
  final String? location;
  final String? schedule;
  final String? seatsLeft;
  final String? time;
  final String? description;
  final double? rating;
  final int? reviews;
  final double? progress; // 0.0 to 1.0 for ongoing courses
  final DateTime? completionDate; // For completed courses
  final String? moduleInfo;

  Course({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.price,
    this.imageUrl = '',
    this.isNew = false,
    this.isPopular = false,
    this.instructorName,
    this.instructorImage,
    this.instructorExperience,
    this.location,
    this.schedule,
    this.seatsLeft,
    this.time,
    this.description,
    this.rating,
    this.reviews,
    this.progress,
    this.completionDate,
    this.moduleInfo,
  });
}
