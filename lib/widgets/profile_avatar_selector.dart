import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class ProfileAvatarSelector extends StatelessWidget {
  final String? selectedAvatar;
  final Function(String) onAvatarSelected;
  final String childName;

  const ProfileAvatarSelector({
    super.key,
    required this.selectedAvatar,
    required this.onAvatarSelected,
    required this.childName,
  });

  static const List<Map<String, dynamic>> avatars = [
    {'icon': Icons.child_care, 'color': Color(0xFFFF6B6B), 'id': 'child_care'},
    {'icon': Icons.face, 'color': Color(0xFF4ECDC4), 'id': 'face'},
    {'icon': Icons.sentiment_very_satisfied, 'color': Color(0xFF45B7D1), 'id': 'happy'},
    {'icon': Icons.auto_awesome, 'color': Color(0xFF96CEB4), 'id': 'star'},
    {'icon': Icons.favorite, 'color': Color(0xFFFECEA8), 'id': 'heart'},
    {'icon': Icons.pets, 'color': Color(0xFFDDA0DD), 'id': 'pets'},
    {'icon': Icons.sports_soccer, 'color': Color(0xFF98D8C8), 'id': 'sports'},
    {'icon': Icons.palette, 'color': Color(0xFFF7DC6F), 'id': 'art'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.accentColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.account_circle,
                color: AppColors.accentColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Choose Avatar',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: selectedAvatar != null
                  ? [
                      avatars.firstWhere((a) => a['id'] == selectedAvatar)['color'],
                      avatars.firstWhere((a) => a['id'] == selectedAvatar)['color'].withOpacity(0.7),
                    ]
                  : [
                      AppColors.primaryColor,
                      AppColors.primaryColor.withOpacity(0.7),
                    ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: (selectedAvatar != null
                        ? avatars.firstWhere((a) => a['id'] == selectedAvatar)['color']
                        : AppColors.primaryColor)
                    .withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Icon(
            selectedAvatar != null
                ? avatars.firstWhere((a) => a['id'] == selectedAvatar)['icon']
                : Icons.child_care,
            color: Colors.white,
            size: 48,
          ),
        ),
        if (childName.isNotEmpty)
          const SizedBox(height: 16),
        if (childName.isNotEmpty)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowColor.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              childName,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1,
            ),
            itemCount: avatars.length,
            itemBuilder: (context, index) {
              final avatar = avatars[index];
              final isSelected = selectedAvatar == avatar['id'];
              
              return GestureDetector(
                onTap: () => onAvatarSelected(avatar['id']),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        avatar['color'],
                        avatar['color'].withOpacity(0.8),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? AppColors.textPrimary : Colors.transparent,
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isSelected
                            ? avatar['color'].withOpacity(0.4)
                            : avatar['color'].withOpacity(0.2),
                        blurRadius: isSelected ? 12 : 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    avatar['icon'],
                    color: Colors.white,
                    size: isSelected ? 32 : 28,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}