import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../shared/press_scale.dart';

const double kCategoryCardWidth = 148;
const double kCategoryCardHeight = 147;

class _Shell extends StatelessWidget {
  final Color color;
  final List<Widget> children;

  const _Shell({required this.color, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: kCategoryCardWidth,
      height: kCategoryCardHeight,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Stack(children: children),
    );
  }
}

Widget _faceAt(String asset, double cx, double cy) {
  return Positioned(
    left: cx - 17.5,
    top: cy - 17.5,
    child: Container(
      width: 35,
      height: 35,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(image: AssetImage(asset), fit: BoxFit.cover),
      ),
    ),
  );
}

Widget _iconAt(IconData icon, Color color, double cx, double cy) {
  return Positioned(
    left: cx - 14,
    top: cy - 14,
    child: Icon(icon, size: 28, color: color),
  );
}

Widget _badgeAt(String text, double cx, double cy) {
  return Positioned(
    left: cx - 16.5,
    top: cy - 16.5,
    child: Container(
      width: 33,
      height: 33,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.ink,
        shape: BoxShape.circle,
      ),
      child: Text(
        text,
        style: AppTextStyles.onDarkLabel.copyWith(
          fontSize: 9.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}

class TopDoctorsCard extends StatelessWidget {
  final VoidCallback? onTap;

  const TopDoctorsCard({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: _Shell(
        color: AppColors.primary,
        children: [
          Positioned(
            left: 14,
            top: 16,
            child: Text('Top Doctors', style: AppTextStyles.onDarkLabel),
          ),
          Positioned(
            right: 10,
            top: 10,
            child: Container(
              width: 33,
              height: 33,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white54),
              ),
              child: const Icon(
                PhosphorIconsLight.arrowUpRight,
                size: 16,
                color: Colors.white,
              ),
            ),
          ),
          _faceAt(AppAssets.top1, 29, 67),
          _faceAt(AppAssets.top2, 68, 65),
          _faceAt(AppAssets.top3, 108, 79),
          _faceAt(AppAssets.top4, 76, 110),
          _badgeAt('17+', 120, 119),
        ],
      ),
    );
  }
}

class SpecialtyCard extends StatelessWidget {
  const SpecialtyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _Shell(
      color: AppColors.surface,
      children: [
        Positioned(
          left: 14,
          top: 16,
          child: Text('Specialty Doctors', style: AppTextStyles.label),
        ),
        const Positioned(
          right: 14,
          top: 16,
          child: Icon(
            PhosphorIconsLight.arrowUpRight,
            size: 14,
            color: AppColors.textPrimary,
          ),
        ),
        _iconAt(PhosphorIconsFill.heart, const Color(0xFFE5484D), 26, 65),
        _iconAt(PhosphorIconsFill.brain, const Color(0xFFE56B7A), 65, 65),
        _iconAt(PhosphorIconsFill.tooth, const Color(0xFFE8C77A), 105, 80),
        _iconAt(PhosphorIconsFill.eye, const Color(0xFF3B6FD8), 75, 108),
        _badgeAt('15+', 117, 119),
      ],
    );
  }
}

class EmergencyCard extends StatelessWidget {
  const EmergencyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _Shell(
      color: AppColors.surface,
      children: [
        Positioned(
          left: 14,
          top: 16,
          child: Text('Emergency Services', style: AppTextStyles.label),
        ),
        _iconAt(PhosphorIconsFill.ambulance, const Color(0xFF3B6FD8), 35, 66),
        _iconAt(PhosphorIconsFill.firstAidKit, const Color(0xFFE5484D), 76, 66),
        _iconAt(PhosphorIconsFill.pill, const Color(0xFF0E9E5B), 55, 108),
        _badgeAt('15+', 117, 119),
      ],
    );
  }
}