import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';

/// Round photo, or the first letter of the name when there is no photo.
class SupervisorAvatar extends StatelessWidget {
  const SupervisorAvatar({super.key, required this.name, this.photoUrl, this.size = 56});

  final String name;
  final String? photoUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    final fallback = Center(
      child: Text(
        name.isEmpty ? '؟' : name.characters.first,
        style: AppTextStyles.title.copyWith(color: AppColors.surface, fontSize: size * 0.4),
      ),
    );
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primary,
        border: Border.all(color: AppColors.gold, width: 2),
      ),
      child: photoUrl == null || photoUrl!.isEmpty
          ? fallback
          : Image.network(photoUrl!, fit: BoxFit.cover, errorBuilder: (_, _, _) => fallback),
    );
  }
}
