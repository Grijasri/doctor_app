import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'press_scale.dart';

class NavCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final double size;

  const NavCircleButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Color(0x0F000000),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, size: 22, color: AppColors.textPrimary),
      ),
    );
  }
}

class BottomNavBar extends StatelessWidget {
  final VoidCallback? onCalendarTap;
  final VoidCallback? onAssistantTap;
  final VoidCallback? onMapTap;
  final VoidCallback? onChatTap;

  const BottomNavBar({
    super.key,
    this.onCalendarTap,
    this.onAssistantTap,
    this.onMapTap,
    this.onChatTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        NavCircleButton(
          icon: PhosphorIconsLight.calendarBlank,
          onTap: onCalendarTap,
        ),
        const Spacer(),
        _AssistantPill(onTap: onAssistantTap),
        const Spacer(),
        NavCircleButton(
          icon: PhosphorIconsLight.mapTrifold,
          onTap: onMapTap,
        ),
        const SizedBox(width: 6),
        NavCircleButton(
          icon: PhosphorIconsLight.chatCircleDots,
          onTap: onChatTap,
        ),
      ],
    );
  }
}

class _AssistantPill extends StatelessWidget {
  final VoidCallback? onTap;

  const _AssistantPill({this.onTap});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        height: 46,
        padding: const EdgeInsets.only(left: 4, right: 18),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  center: Alignment(-0.3, -0.3),
                  colors: [
                    Color(0xFFE8F7EE),
                    Color(0xFF4FB3A0),
                    Color(0xFF1E6FA8),
                    Color(0xFF0C4A3C),
                  ],
                  stops: [0.0, 0.35, 0.7, 1.0],
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'AI Assistant',
              style: AppTextStyles.button.copyWith(fontSize: 10.5),
            ),
          ],
        ),
      ),
    );
  }
}