class User {
  final String id;
  final String name;
  final String role;
  final String imageUrl;
  final int completedCourses;
  final int certificates;

  User({
    required this.id,
    required this.name,
    required this.role,
    this.imageUrl = '',
    this.completedCourses = 0,
    this.certificates = 0,
  });
}

class SuccessStory {
  final String id;
  final String userName;
  final String userRole;
  final String userImage;
  final String quote;

  SuccessStory({
    required this.id,
    required this.userName,
    required this.userRole,
    required this.userImage,
    required this.quote,
  });
}
