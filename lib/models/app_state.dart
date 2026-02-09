import 'package:flutter/material.dart';

/// 应用程序全局状态管理
class AppState extends ChangeNotifier {
  /// 当前选中的底部导航索引
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  /// 选中的课程标题
  String _selectedCourseTitle = '家庭天地';
  String get selectedCourseTitle => _selectedCourseTitle;

  /// 选中的课程详情标题
  String _selectedLessonTitle = '';
  String get selectedLessonTitle => _selectedLessonTitle;

  /// 设置底部导航索引
  void setIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  /// 设置选中的课程并通知
  void selectCourse(String title) {
    _selectedCourseTitle = title;
    notifyListeners();
  }

  /// 设置选中的小节并通知
  void selectLesson(String title) {
    _selectedLessonTitle = title;
    notifyListeners();
  }
}
