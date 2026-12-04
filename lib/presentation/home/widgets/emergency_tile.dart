import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../shared/press_scale.dart';

class EmergencyTile extends StatelessWidget {
  final VoidCallback? onTap;

  const EmergencyTile({super.key, this.onTap});

  Widget _bubble(IconData icon, Color color, double cx, double cy) {
    return Positioned(
      left: cx - 20,
      top: cy - 20,
      child: Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20, color: color),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 14,
              top: 16,
              child: Text(
                'Emergency\nServices',
                style: AppTextStyles.onDarkLabel.copyWith(fontSize: 10.5),
              ),
            ),
            Positioned(
              right: 12,
              top: 12,
              child: Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white54),
                ),
                child: const Icon(
                  PhosphorIconsLight.arrowUpRight,
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ),
            _bubble(PhosphorIconsFill.ambulance, const Color(0xFF3B6FD8), 73, 102),
            _bubble(PhosphorIconsFill.firstAidKit, const Color(0xFFE5484D), 110, 102),
            _bubble(PhosphorIconsFill.firstAid, const Color(0xFFE5484D), 42, 126),
            _bubble(PhosphorIconsFill.wheelchair, const Color(0xFF3B6FD8), 142, 126),
            _bubble(PhosphorIconsFill.pill, const Color(0xFF0E9E5B), 27, 162),
            _bubble(PhosphorIconsFill.flask, const Color(0xFF0E9E5B), 158, 162),
            Positioned(
              left: 95 - 19,
              top: 162 - 19,
              child: Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.ink,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '15+',
                  style: AppTextStyles.onDarkLabel.copyWith(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}