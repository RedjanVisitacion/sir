import 'package:flutter/foundation.dart';

/// Provider for Admin Web Mirror state management
/// Mirrors the exact functionality of the admin web dashboard provider
class AdminWebMirrorProvider extends ChangeNotifier {
  int _currentIndex = 0;
  bool _isExpanded = true;

  // Page titles for AppBar (random text for professor submission)
  final List<String> _pageTitles = [
    'Project Overview',
    'Team Members',
    'Analytics Hub',
    'Live Feed',
    'Content Moderation',
    'Learning Center',
    'System Preferences',
    'Access Control',
  ];

  // Page subtitles for AppBar (random text for professor submission)
  final List<String> _pageSubtitles = [
    'Main Control Interface',
    'Member Management Portal',
    'Data Analytics Dashboard',
    'Real-time Monitoring',
    'Content Review System',
    'Educational Resources',
    'Configuration Center',
    'Permission Management',
  ];

  int get currentIndex => _currentIndex;
  bool get isExpanded => _isExpanded;
  String get currentPageTitle => _pageTitles[_currentIndex];
  String get currentPageSubtitle => _pageSubtitles[_currentIndex];

  void setCurrentIndex(int index) {
    if (_currentIndex != index) {
      _currentIndex = index;
      notifyListeners();
    }
  }

  void toggleSidebar() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }
}

