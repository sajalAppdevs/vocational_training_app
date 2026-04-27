import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../models/course_model.dart';
import '../models/user_model.dart';

class DummyData {
  static final List<Category> categories = [
    Category(id: '1', title: 'সেলাই', icon: Icons.checkroom),
    Category(id: '2', title: 'ওয়েল্ডিং', icon: Icons.hardware),
    Category(id: '3', title: 'ইলেকট্রিশিয়ান', icon: Icons.electric_bolt),
    Category(id: '4', title: 'মেরামত', icon: Icons.build),
  ];

  static final List<Course> popularCourses = [
    Course(
      id: 'c1',
      title: 'অ্যাডভান্সড মোটর মেকানিক্স',
      subtitle: 'ঢাকা স্কিল সেন্টার',
      duration: '৩ মাস',
      price: '৫০০ টাকা',
      isNew: true,
      isPopular: true,
    ),
    Course(
      id: 'c2',
      title: 'টেইলারিং ও ড্রেস মেকিং',
      subtitle: 'মহিলা কারিগরি প্রশিক্ষণ কেন্দ্র',
      duration: '৩ মাস',
      price: 'বিনামূল্যে',
      isPopular: true,
    ),
  ];

  static final List<SuccessStory> successStories = [
    SuccessStory(
      id: 's1',
      userName: 'রহিমা আক্তার',
      userRole: 'এখন উদ্যোক্তা',
      userImage: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&q=80&w=150&h=150', // placeholder
      quote: '"সেলাই প্রশিক্ষণ নিয়ে আমি এখন মাসে ১৫,০০০ টাকা আয় করছি।"',
    ),
    SuccessStory(
      id: 's2',
      userName: 'আব্দুল করিম',
      userRole: 'মেকানিক',
      userImage: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&q=80&w=150&h=150',
      quote: '"এই অ্যাপের মাধ্যমে কোর্স করে আমি এখন একটি স্বনামধন্য কোম্পানিতে কাজ করছি।"',
    ),
  ];

  static final Course courseDetails = Course(
    id: 'c2',
    title: 'দর্জি প্রশিক্ষণ ও ফ্যাশন ডিজাইন',
    subtitle: 'মহিলা কারিগরি প্রশিক্ষণ কেন্দ্র',
    duration: '৩ মাস',
    price: 'বিনামূল্যে',
    instructorName: 'রহিমা খাতুন',
    instructorExperience: '১০ বছরের অভিজ্ঞতা',
    instructorImage: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&q=80&w=150&h=150',
    location: 'মিরপুর ১০, ঢাকা',
    schedule: 'শনি - বৃহস্পতি',
    seatsLeft: '৫টি অবশিষ্ট',
    time: '১০:০০ - ১৪:০০',
    description: 'এই কোর্সে আপনি আধুনিক সেলাই মেশিন পরিচালনা, কাপড়ের সঠিক মাপ নেওয়া এবং বিভিন্ন ডিজাইনের উন্নত মানের পোশাক তৈরি হাতে-কলমে শিখবেন। কোর্স শেষে সার্টিফিকেট প্রদান করা হবে।',
  );

  static final List<String> recentSearches = [
    'সেলাই',
    'ইলেকট্রিশিয়ান',
    'রান্না',
  ];

  static final List<Course> recommendedCourses = [
    Course(
      id: 'r1',
      title: 'কম্পিউটার ট্রেনিং',
      subtitle: 'অফিস ম্যানেজমেন্ট ও টাইপিং কোর্স',
      duration: '',
      price: '৪০০০',
      isNew: true,
      rating: 4.8,
      reviews: 120,
      imageUrl: 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?auto=format&fit=crop&q=80&w=600&h=400',
    ),
    Course(
      id: 'r2',
      title: 'গ্রাফিক্স ডিজাইন',
      subtitle: 'লোগো ও ব্যানার ডিজাইনের পূর্ণাঙ্গ গাইড',
      duration: '',
      price: '৬০০০',
      isPopular: true,
      rating: 4.9,
      reviews: 250,
      imageUrl: 'https://images.unsplash.com/photo-1626785774573-4b799315345d?auto=format&fit=crop&q=80&w=600&h=400',
    ),
    Course(
      id: 'r3',
      title: 'ইলেকট্রিক্যাল ওয়ার্কস',
      subtitle: 'হাউস ওয়ারিং ও মেইনটেন্যান্স',
      duration: '',
      price: '৩৫০০',
      rating: 4.5,
      reviews: 85,
      imageUrl: 'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?auto=format&fit=crop&q=80&w=600&h=400',
    ),
  ];

  static final List<Course> ongoingCourses = [
    Course(
      id: 'o1',
      title: 'টেইলারিং ও ড্রেস মেকিং',
      subtitle: 'মডিউল ০৪: ব্লাউজ কাটিং',
      duration: '',
      price: '',
      progress: 0.60,
      imageUrl: 'https://images.unsplash.com/photo-1556228578-0d85b1a4d571?auto=format&fit=crop&q=80&w=300&h=300',
    ),
    Course(
      id: 'o2',
      title: 'বেসিক ইলেকট্রিক্যাল ওয়ার্কস',
      subtitle: 'মডিউল ০২: সার্কিট সংযোগ',
      duration: '',
      price: '',
      progress: 0.25,
      imageUrl: 'https://images.unsplash.com/photo-1621905252507-b35492cc74b4?auto=format&fit=crop&q=80&w=300&h=300',
    ),
  ];

  static final List<Course> completedCourses = [
    Course(
      id: 'cp1',
      title: 'গ্রাফিক্স ডিজাইন বেসিক',
      subtitle: '',
      duration: '',
      price: '',
      completionDate: DateTime(2024, 5, 12),
    ),
    Course(
      id: 'cp2',
      title: 'ফ্রুট ও ভেজিটেবল প্রসেসিং',
      subtitle: '',
      duration: '',
      price: '',
      completionDate: DateTime(2024, 4, 5),
    ),
  ];
  
  static final List<Course> myCoursesRecommended = [
    Course(
      id: 'mcr1',
      title: 'মোবাইল ফোন সার্ভিসিং',
      subtitle: '১৫টি মডিউল',
      duration: '',
      price: '',
      moduleInfo: 'টেকনিক্যাল',
      imageUrl: 'https://images.unsplash.com/photo-1588508065123-287b28e8c9ee?auto=format&fit=crop&q=80&w=300&h=300',
    ),
    Course(
      id: 'mcr2',
      title: 'ফুড ও বেভারেজ সার্ভিস',
      subtitle: '১০টি মডিউল',
      duration: '',
      price: '',
      moduleInfo: 'সার্ভিস',
      imageUrl: 'https://images.unsplash.com/photo-1556740738-b6a63e27c4df?auto=format&fit=crop&q=80&w=300&h=300',
    ),
  ];

  static final User currentUser = User(
    id: 'u1',
    name: 'রহিমা আক্তার',
    role: 'সফটওয়্যার ইঞ্জিনিয়ারিং শিক্ষার্থী',
    completedCourses: 12,
    certificates: 12,
    imageUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&q=80&w=300&h=300',
  );
}
