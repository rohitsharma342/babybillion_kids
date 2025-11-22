import 'package:flutter/foundation.dart';
import '../models/banner.dart';

class BannerService extends ChangeNotifier {
  List<BannerModel> _banners = [];
  int _currentBannerIndex = 0;
  bool _isLoading = false;

  List<BannerModel> get banners => _banners.where((banner) => banner.isValidForDisplay).toList();
  int get currentBannerIndex => _currentBannerIndex;
  bool get isLoading => _isLoading;
  bool get hasBanners => banners.isNotEmpty;
  
  BannerModel? get currentBanner {
    if (banners.isEmpty) return null;
    if (_currentBannerIndex >= banners.length) {
      _currentBannerIndex = 0;
    }
    return banners[_currentBannerIndex];
  }

  BannerService() {
    _loadMockBanners();
  }

  void _loadMockBanners() {
    _isLoading = true;
    notifyListeners();

    // Simulate API delay
    Future.delayed(const Duration(milliseconds: 500), () {
      _banners = [
        BannerModel(
          id: '1',
          title: 'Welcome to BabyBillion!',
          subtitle: 'Discover amazing educational content for your little ones',
          imageUrl: 'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?w=800&h=400&fit=crop',
          type: BannerType.promotional,
          actionUrl: '/premium',
        ),
        BannerModel(
          id: '2',
          title: 'New Learning Adventures',
          subtitle: 'Explore our latest collection of interactive stories',
          imageUrl: 'https://images.unsplash.com/photo-1513475382585-d06e58bcb0e0?w=800&h=400&fit=crop',
          type: BannerType.educational,
        ),
        BannerModel(
          id: '3',
          title: 'Premium Features',
          subtitle: 'Unlock unlimited access to all content',
          imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800&h=400&fit=crop',
          type: BannerType.feature,
          actionUrl: '/premium',
        ),
      ];
      
      _isLoading = false;
      notifyListeners();
    });
  }

  void nextBanner() {
    if (banners.isEmpty) return;
    
    _currentBannerIndex = (_currentBannerIndex + 1) % banners.length;
    notifyListeners();
  }

  void previousBanner() {
    if (banners.isEmpty) return;
    
    _currentBannerIndex = _currentBannerIndex > 0 
        ? _currentBannerIndex - 1 
        : banners.length - 1;
    notifyListeners();
  }

  void setBannerIndex(int index) {
    if (index >= 0 && index < banners.length) {
      _currentBannerIndex = index;
      notifyListeners();
    }
  }

  void onBannerTap(BannerModel banner) {
    // Handle banner tap action
    if (banner.actionUrl != null) {
      // Navigate to action URL or handle specific actions
      debugPrint('Banner tapped: ${banner.title}, Action: ${banner.actionUrl}');
    }
  }

  Future<void> refreshBanners() async {
    _isLoading = true;
    notifyListeners();
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    _loadMockBanners();
  }
}