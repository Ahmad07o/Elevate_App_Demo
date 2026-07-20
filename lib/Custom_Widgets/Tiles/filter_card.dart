import 'package:elevate_app/Custom_Widgets/Text/custom_text.dart';
import 'package:flutter/material.dart';

class SkillBadge {
  final String skillID;
  final String skillName;
  final double score;
  final String tier;
  final String badgeImage;

  const SkillBadge({
    required this.skillID,
    required this.skillName,
    required this.score,
    required this.tier,
    required this.badgeImage,
  });
}

class FilterCard extends StatelessWidget {
  final SkillBadge badge;

  const FilterCard({super.key, required this.badge});

  Color get tierColor {
    switch (badge.tier) {
      case 'Gold':
        return const Color(0xFFFFB800);
      case 'Silver':
        return const Color(0xFF9E9E9E);
      default:
        return const Color(0xFFCD7F32);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tierColor.withAlpha(100), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: tierColor.withAlpha(40),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(badge.badgeImage, width: 28, height: 28),
          const SizedBox(height: 4),
          CustomText(
            text: badge.skillName,
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1A1A1A),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          CustomText(
            text: badge.tier,
            fontSize: 9,
            fontWeight: FontWeight.w500,
            color: tierColor,
          ),
        ],
      ),
    );
  }
}
