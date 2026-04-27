# বৃত্তিমূলক শিক্ষা (Vocational Training App)

A modern, responsive vocational training mobile application built with Flutter and GetX. The application connects users with various technical and vocational courses like Sewing, Electrical Works, Welding, Graphics Design, and more.

## ✨ Features

- **Home Screen**: Browse popular courses, explore categories, and read success stories from past students.
- **Course Details**: View detailed information about a course including the instructor's background, schedule, duration, available seats, and apply directly.
- **Search System**: Search for specific courses with a clean UI displaying recent searches and personalized recommendations.
- **My Courses**: Track your learning progress with ongoing courses (complete with progress bars) and access your completed courses and certificates.
- **User Profile**: View your learning statistics (completed courses, total certificates), manage account settings, and invite friends.

## 📸 App Screenshots

| Home | Search | My Courses |
|:---:|:---:|:---:|
| <img src="screenshots/home.png" width="250"> | <img src="screenshots/search.png" width="250"> | <img src="screenshots/my_courses.png" width="250"> |

| Course Details | Profile |
|:---:|:---:|
| <img src="screenshots/course_details.png" width="250"> | <img src="screenshots/profile.png" width="250"> |

## 🛠️ Tech Stack & Architecture

- **Framework**: [Flutter](https://flutter.dev/) (Dart)
- **State Management**: [GetX](https://pub.dev/packages/get)
- **Architecture Pattern**: Model-View-Controller (MVC)
  - `models/`: Contains standard data structures (`Course`, `User`, `Category`, `SuccessStory`).
  - `controllers/`: GetX controllers managing the logic and reactive states for each screen.
  - `screens/`: UI Views corresponding to different pages of the application.
  - `widgets/`: Reusable, modular UI components (e.g., `CourseCard`, `SuccessStoryCard`, `CategoryIconBtn`).
  - `core/`: Application constants, theme definitions, and dummy data.

## 🎨 UI/UX Design

The application emphasizes a **Dynamic and Premium Design**:
- **Modern Color Palette**: Uses an energetic primary green (`#00D261`) with harmonious light green and off-white backgrounds.
- **Typography**: Uses modern sans-serif fonts to ensure readability.
- **Responsiveness**: Reusable custom widgets automatically adapt to different mobile screen sizes.
- **Localization**: Built entirely with Bengali text and data matching the local context.

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (v3.0.0 or higher)
- Dart SDK
- An IDE (Android Studio, VS Code, etc.)

### Installation

1. **Clone the repository** (if applicable) or open the project folder in your IDE.
2. **Fetch dependencies**:
   ```bash
   flutter pub get
   ```
3. **Run the app**:
   ```bash
   flutter run
   ```

## 📁 Folder Structure

```
lib/
├── controllers/
│   ├── home_controller.dart
│   ├── main_binding.dart
│   ├── main_controller.dart
│   ├── my_courses_controller.dart
│   ├── profile_controller.dart
│   └── search_controller.dart
├── core/
│   ├── constants.dart
│   ├── dummy_data.dart
│   └── theme.dart
├── models/
│   ├── category_model.dart
│   ├── course_model.dart
│   └── user_model.dart
├── screens/
│   ├── course_details_bottom_sheet.dart
│   ├── home_screen.dart
│   ├── main_screen.dart
│   ├── my_courses_screen.dart
│   ├── profile_screen.dart
│   └── search_screen.dart
├── widgets/
│   ├── category_icon_btn.dart
│   ├── completed_course_card.dart
│   ├── course_card.dart
│   ├── custom_text_field.dart
│   ├── ongoing_course_card.dart
│   ├── recommended_course_card.dart
│   ├── small_course_card.dart
│   └── success_story_card.dart
└── main.dart
```

## 📝 License
This project is for demonstration and educational purposes.
