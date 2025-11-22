import 'package:flutter/material.dart';
import '../models/video.dart';
import '../models/category.dart';
import '../models/child_profile.dart';

class VideoService extends ChangeNotifier {
  List<Video> _videos = [];
  List<Category> _categories = [];
  List<ChildProfile> _profiles = [];
  String _selectedCategory = 'all';
  bool _hasSubscription = false;
  bool _hasTrialAccess = false;
  int _currentVideoIndex = 0;

  List<Video> get videos => _videos;
  List<Category> get categories => _categories;
  List<ChildProfile> get profiles => _profiles;
  String get selectedCategory => _selectedCategory;
  bool get hasSubscription => _hasSubscription;
  bool get hasTrialAccess => _hasTrialAccess;
  int get currentVideoIndex => _currentVideoIndex;

  VideoService() {
    _loadMockData();
  }

  void _loadMockData() {
    _categories = [
      Category(
        id: 'all',
        name: 'All',
        icon: '🎬',
        color: '#FFDB10',
        ageGroups: ['0-2 Years', '3-5 Years', '6-8 Years'],
      ),
      Category(
        id: 'nursery',
        name: 'Nursery Rhymes',
        icon: '🎵',
        color: '#FF6B6B',
        ageGroups: ['0-2 Years', '3-5 Years'],
      ),
      Category(
        id: 'stories',
        name: 'Stories',
        icon: '📚',
        color: '#4ECDC4',
        ageGroups: ['3-5 Years', '6-8 Years'],
      ),
      Category(
        id: 'learning',
        name: 'Learning',
        icon: '🎓',
        color: '#95E1D3',
        ageGroups: ['3-5 Years', '6-8 Years'],
      ),
      Category(
        id: 'fun',
        name: 'Fun & Games',
        icon: '🎮',
        color: '#F093FB',
        ageGroups: ['0-2 Years', '3-5 Years', '6-8 Years'],
      ),
    ];

    _videos = [
      Video(
        id: '1',
        title: 'Twinkle Twinkle Little Star',
        description: 'Classic nursery rhyme with beautiful animations',
        thumbnailUrl: 'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?w=400',
        videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
        duration: const Duration(minutes: 2, seconds: 30),
        category: 'nursery',
        ageGroups: ['0-2 Years', '3-5 Years'],
        likes: 1250,
        dislikes: 23,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Video(
        id: '2',
        title: 'ABC Learning Song',
        description: 'Learn the alphabet with fun characters',
        thumbnailUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
        videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
        duration: const Duration(minutes: 3, seconds: 45),
        category: 'learning',
        ageGroups: ['3-5 Years'],
        likes: 892,
        dislikes: 15,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Video(
        id: '3',
        title: 'The Hungry Caterpillar',
        description: 'Beautiful story about a caterpillar becoming a butterfly',
        thumbnailUrl: 'https://images.unsplash.com/photo-1518717758536-85ae29035b6d?w=400',
        videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
        duration: const Duration(minutes: 5, seconds: 20),
        category: 'stories',
        ageGroups: ['3-5 Years', '6-8 Years'],
        likes: 2340,
        dislikes: 45,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
      Video(
        id: '4',
        title: 'Counting Numbers 1-10',
        description: 'Learn to count with colorful animations',
        thumbnailUrl: 'https://images.unsplash.com/photo-1596464716127-f2a82984de30?w=400',
        videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
        duration: const Duration(minutes: 4, seconds: 10),
        category: 'learning',
        ageGroups: ['0-2 Years', '3-5 Years'],
        likes: 1567,
        dislikes: 28,
        createdAt: DateTime.now().subtract(const Duration(days: 4)),
      ),
      Video(
        id: '5',
        title: 'Animal Sounds Fun',
        description: 'Guess the animal sounds game',
        thumbnailUrl: 'https://images.unsplash.com/photo-1425082661705-1834bfd09dca?w=400',
        videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
        duration: const Duration(minutes: 3, seconds: 30),
        category: 'fun',
        ageGroups: ['0-2 Years', '3-5 Years', '6-8 Years'],
        likes: 3421,
        dislikes: 67,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      Video(
        id: '6',
        title: 'Color Learning Song',
        description: 'Learn colors with fun music and visuals',
        thumbnailUrl: 'https://images.unsplash.com/photo-1513475382585-d06e58bcb0e0?w=400',
        videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
        duration: const Duration(minutes: 2, seconds: 45),
        category: 'learning',
        ageGroups: ['0-2 Years', '3-5 Years'],
        likes: 987,
        dislikes: 12,
        createdAt: DateTime.now().subtract(const Duration(days: 6)),
      ),
    ];
    notifyListeners();
  }

  List<Video> getVideosByCategory(String categoryId) {
    if (categoryId == 'all') {
      return _videos;
    }
    return _videos.where((video) => video.category == categoryId).toList();
  }

  void selectCategory(String categoryId) {
    _selectedCategory = categoryId;
    notifyListeners();
  }

  void addProfile(ChildProfile profile) {
    _profiles.add(profile);
    notifyListeners();
  }

  void removeProfile(String profileId) {
    _profiles.removeWhere((profile) => profile.id == profileId);
    notifyListeners();
  }

  void activateTrial() {
    _hasTrialAccess = true;
    notifyListeners();
  }

  void activateSubscription() {
    _hasSubscription = true;
    _hasTrialAccess = false;
    notifyListeners();
  }

  void toggleLike(String videoId) {
    final videoIndex = _videos.indexWhere((video) => video.id == videoId);
    if (videoIndex != -1) {
      final video = _videos[videoIndex];
      if (video.isLiked) {
        video.isLiked = false;
      } else {
        video.isLiked = true;
        video.isDisliked = false;
      }
      notifyListeners();
    }
  }

  void toggleDislike(String videoId) {
    final videoIndex = _videos.indexWhere((video) => video.id == videoId);
    if (videoIndex != -1) {
      final video = _videos[videoIndex];
      if (video.isDisliked) {
        video.isDisliked = false;
      } else {
        video.isDisliked = true;
        video.isLiked = false;
      }
      notifyListeners();
    }
  }

  void setCurrentVideoIndex(int index) {
    _currentVideoIndex = index;
    notifyListeners();
  }

  void nextVideo() {
    if (_currentVideoIndex < _videos.length - 1) {
      _currentVideoIndex++;
      notifyListeners();
    }
  }

  void previousVideo() {
    if (_currentVideoIndex > 0) {
      _currentVideoIndex--;
      notifyListeners();
    }
  }
}